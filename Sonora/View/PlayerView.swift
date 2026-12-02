//
//  PlayerView.swift
//  Sonora
//

import SwiftUI

/// Reproductor: Rincón Lo-Fi, canción actual, mezcla de sonidos y temporizador
/// de la plantilla activa (la última que se puso a sonar).
struct PlayerView: View {
    @EnvironmentObject private var store: TemplateStore
    @AppStorage(StorageKeys.lastTemplateID) private var lastTemplateID = ""
    @StateObject private var viewModel = PlayerViewModel()

    var body: some View {
        Group {
            if let template = viewModel.template {
                ScrollView {
                    VStack(spacing: 24) {
                        roomHeader(template)
                        VStack(spacing: 28) {
                            nowPlaying(template)
                            mixSection
                            timerSection(template)
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.bottom, 24)
                }
                .ignoresSafeArea(edges: .top)
            } else {
                EmptyStateView(title: "Elige un ambiente",
                               message: "Pulsa play en una plantilla de Inicio o de Mis plantillas.",
                               systemImage: "play.circle")
            }
        }
        .background(Color.fondo)
        .navigationTitle("Reproductor")
        .toolbar(.hidden, for: .navigationBar)
        .onAppear { viewModel.load(store.template(withID: lastTemplateID)) }
        .onChange(of: lastTemplateID) { viewModel.load(store.template(withID: lastTemplateID)) }
        .onChange(of: viewModel.template) { viewModel.save(to: store) }
    }

    // MARK: - Secciones

    private func roomHeader(_ template: Template) -> some View {
        // La imagen va como overlay de un marco fijo: con scaledToFill sola, su ancho real
        // (más que la pantalla) empujaba todo el contenido fuera de los bordes.
        Color.clear
            .frame(height: 330)
            .frame(maxWidth: .infinity)
            .overlay {
                Image(.ilustracionRinconLofi)
                    .resizable()
                    .scaledToFill()
            }
            .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 32, bottomTrailingRadius: 32))
            .accessibilityElement()
            .accessibilityLabel("Rincón Lo-Fi: un cuarto acogedor con plantas y un sillón")
            .overlay(alignment: .bottomLeading) {
                Label("EN REPRODUCCIÓN", systemImage: "circle.fill")
                    .font(.texto(10, .semiBold))
                    .tracking(1)
                    .foregroundStyle(Color.cafeOscuro)
                    .imageScale(.small)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(.white.opacity(0.8), in: Capsule())
                    .padding(16)
            }
            .overlay(alignment: .topTrailing) {
                // Lápiz: edita la plantilla que está sonando.
                NavigationLink {
                    TemplateEditorView(template: template)
                } label: {
                    Image(systemName: "pencil")
                        .foregroundStyle(Color.cafeOscuro)
                        .frame(width: 40, height: 40)
                        .background(.white.opacity(0.85), in: Circle())
                }
                .accessibilityLabel("Editar ambiente")
                .padding(.top, 60)
                .padding(.trailing, 16)
            }
    }

    private func nowPlaying(_ template: Template) -> some View {
        VStack(spacing: 16) {
            HStack(spacing: 14) {
                AsyncImage(url: viewModel.currentTrack?.coverURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Image(systemName: "leaf")
                        .font(.system(size: 20))
                        .foregroundStyle(Color.cafeOscuro)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(template.purpose.color)
                }
                .frame(width: 52, height: 52)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 3) {
                    Text(template.name.uppercased())
                        .font(.texto(10, .semiBold))
                        .tracking(1.5)
                        .foregroundStyle(Color.textoSecundario)
                    Text(viewModel.currentTrack?.title ?? "Sin canciones")
                        .font(.titulo(20))
                        .foregroundStyle(Color.textoPrincipal)
                        .lineLimit(1)
                    Text(viewModel.currentTrack?.artist ?? "Agrega música con el lápiz")
                        .font(.texto(12))
                        .foregroundStyle(Color.textoSecundario)
                        .lineLimit(1)
                }

                Spacer()

                Button {
                    viewModel.template?.isFavorite.toggle()
                } label: {
                    Image(systemName: template.isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 20))
                        .foregroundStyle(template.isFavorite ? Color.corazon : Color.textoPrincipal)
                }
                .accessibilityLabel(template.isFavorite ? "Quitar ambiente de favoritas" : "Marcar ambiente como favorito")
            }

            // Progreso de la canción.
            VStack(spacing: 2) {
                Slider(value: $viewModel.elapsed, in: 0...Double(max(viewModel.currentTrack?.duration ?? 1, 1)))
                    .tint(.accion)
                    .disabled(viewModel.currentTrack == nil)
                    .accessibilityLabel("Progreso de la canción")
                HStack {
                    Text(timeText(viewModel.elapsed))
                    Spacer()
                    Text(viewModel.currentTrack?.formattedDuration ?? "0:00")
                }
                .font(.texto(10))
                .foregroundStyle(Color.textoSecundario)
                .monospacedDigit()
            }

            // Anterior / reproducir / siguiente.
            HStack(spacing: 40) {
                Button(action: viewModel.previous) {
                    Image(systemName: "chevron.left")
                }
                .disabled(!viewModel.hasPrevious)
                .accessibilityLabel("Canción anterior")

                Button(action: viewModel.togglePlay) {
                    Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(.white)
                        .frame(width: 64, height: 64)
                        .background(Color.cafeOscuro, in: Circle())
                }
                .disabled(viewModel.currentTrack == nil)
                .accessibilityLabel(viewModel.isPlaying ? "Pausar" : "Reproducir")

                Button(action: viewModel.next) {
                    Image(systemName: "chevron.right")
                }
                .disabled(!viewModel.hasNext)
                .accessibilityLabel("Canción siguiente")
            }
            .font(.system(size: 20, weight: .medium))
            .foregroundStyle(Color.textoPrincipal)
        }
    }

    private var mixSection: some View {
        VStack(spacing: 10) {
            HStack(alignment: .bottom) {
                SectionHeader(label: "Tu mezcla", title: "Sonidos del ambiente")
                Text("\(viewModel.activeSoundCount) activos")
                    .font(.texto(11))
                    .foregroundStyle(Color.textoSecundario)
                    .fixedSize()
            }

            if let ambiences = viewModel.template?.ambiences.indices {
                ForEach(ambiences, id: \.self) { index in
                    SoundRow(ambience: effectiveVolume(index), showsToggle: false)
                }
            }
        }
    }

    private func timerSection(_ template: Template) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Image(systemName: "timer")
                    .foregroundStyle(Color.cafeOscuro)
                    .frame(width: 36, height: 36)
                    .background(.white.opacity(0.5), in: Circle())
                VStack(alignment: .leading, spacing: 2) {
                    Text("Temporizador")
                        .font(.titulo(16))
                    Text("La música se detendrá suavemente")
                        .font(.texto(11))
                }
                .foregroundStyle(Color.cafeOscuro)
            }

            HStack(spacing: 8) {
                ForEach(PlayerViewModel.timerOptions, id: \.self) { minutes in
                    FilterChip(title: minutes == 60 ? "1 h" : "\(minutes) min",
                               isSelected: template.timer.duration == minutes) {
                        viewModel.setTimer(minutes: minutes)
                    }
                    .environment(\.colorScheme, .light) // el fondo amarillo no cambia de noche
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.amarillo.opacity(0.6), in: RoundedRectangle(cornerRadius: 20))
    }

    // MARK: - Ayudas

    /// En el Reproductor el slider muestra el volumen real: un sonido apagado se ve en 0 %
    /// y al subirlo se enciende.
    private func effectiveVolume(_ index: Int) -> Binding<Ambience> {
        Binding(
            get: {
                guard let ambiences = viewModel.template?.ambiences, ambiences.indices.contains(index) else {
                    return Ambience(id: "", name: "", icon: "speaker")
                }
                var shown = ambiences[index]
                if !shown.isOn { shown.volume = 0 }
                return shown
            },
            set: { newValue in
                guard let count = viewModel.template?.ambiences.count, index < count else { return }
                var changed = newValue
                changed.isOn = newValue.volume > 0
                viewModel.template?.ambiences[index] = changed
            }
        )
    }

    private func timeText(_ seconds: Double) -> String {
        Duration.seconds(Int(seconds)).formatted(.time(pattern: .minuteSecond))
    }
}

#Preview {
    NavigationStack { PlayerView() }
        .environmentObject(TemplateStore())
}
