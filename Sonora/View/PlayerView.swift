//
//  PlayerView.swift
//  Sonora
//

import SwiftUI

// Reproductor: Rincón Lo-Fi, canción actual, mezcla de sonidos y temporizador de la última que se puso a sonar.
struct PlayerView: View {
    @EnvironmentObject private var player: PlayerViewModel
    @State private var confirmsRestart = false

    var body: some View {
        Group {
            if let template = player.template {
                ScrollView {
                    VStack(spacing: 24) {
                        roomHeader(template)
                        VStack(spacing: 28) {
                            if let notice = player.notice {
                                noticeBanner(notice)
                            }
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
        .alert("¿Reiniciar la sesión?", isPresented: $confirmsRestart) {
            Button("Reiniciar", role: .destructive) { player.restartSession() }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Volverás a la primera canción y perderás el avance del temporizador.")
        }
    }

    // Reiniciar siempre pide confirmación: el ícono no tiene texto y no se puede deshacer.
    private func restartTapped() {
        confirmsRestart = true
    }

    // Avisos al usuario.
    private func noticeBanner(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "info.circle")
            Text(text)
                .font(.texto(12))
                .frame(maxWidth: .infinity, alignment: .leading)
            Button {
                player.notice = nil
            } label: {
                Image(systemName: "xmark")
            }
            .accessibilityLabel("Cerrar aviso")
        }
        .foregroundStyle(Color.cafeOscuro)
        .padding(12)
        .background(Color.durazno.opacity(0.7), in: RoundedRectangle(cornerRadius: 14))
    }

    // Secciones del reproductor.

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
                NavigationLink {
                    TemplateEditorView(template: template)
                } label: {
                    Image(systemName: "pencil") // Lápiz: editar la plantilla.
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
                AsyncImage(url: player.currentTrack?.coverURL) { image in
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
                    Text(player.currentTrack?.title ?? "Sin canciones")
                        .font(.titulo(20))
                        .foregroundStyle(Color.textoPrincipal)
                        .lineLimit(1)
                    Text(player.currentTrack?.artist ?? "Agrega música con el lápiz")
                        .font(.texto(12))
                        .foregroundStyle(Color.textoSecundario)
                        .lineLimit(1)
                }

                Spacer()

                // Reiniciar sesión, junto al corazón: los dos actúan sobre el ambiente, no la canción.
                // Siempre visible (atenuado si no hay nada que reiniciar) para que el corazón no se mueva.
                Button(action: restartTapped) {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(Color.textoPrincipal)
                }
                .disabled(!player.canRestart)
                .opacity(player.canRestart ? 1 : 0.35)
                .accessibilityLabel("Reiniciar sesión")
                .accessibilityHint("Vuelve a la primera canción y pone el temporizador en cero")
                .padding(.trailing, 8)

                Button {
                    player.template?.isFavorite.toggle()
                } label: {
                    Image(systemName: template.isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 20))
                        .foregroundStyle(template.isFavorite ? Color.corazon : Color.textoPrincipal)
                }
                .accessibilityLabel(template.isFavorite ? "Quitar ambiente de favoritas" : "Marcar ambiente como favorito")
            }

            // Progreso de la canción.
            VStack(spacing: 2) {
                Slider(value: $player.elapsed,
                       in: 0...Double(max(player.currentTrack?.duration ?? 1, 1))) { editing in
                    // Mientras se arrastra no se actualiza, solo al soltar.
                    player.isSeeking = editing
                    if !editing { player.seek(to: player.elapsed) }
                }
                    .tint(.accion)
                    .disabled(player.currentTrack == nil)
                    .accessibilityLabel("Progreso de la canción")
                HStack {
                    Text(timeText(player.elapsed))
                    Spacer()
                    Text(player.currentTrack?.formattedDuration ?? "0:00")
                }
                .font(.texto(10))
                .foregroundStyle(Color.textoSecundario)
                .monospacedDigit()
            }

            // Acciones del reproductor.
            HStack(spacing: 40) {
                Button(action: player.previous) {
                    Image(systemName: "chevron.left")
                }
                .disabled(!player.hasPrevious)
                .accessibilityLabel("Canción anterior")

                Button(action: player.togglePlay) {
                    Image(systemName: player.isMusicPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(.white)
                        .frame(width: 64, height: 64)
                        .background(Color.cafeOscuro, in: Circle())
                }
                .accessibilityLabel(player.isMusicPlaying ? "Pausar" : "Reproducir")

                Button(action: player.next) {
                    Image(systemName: "chevron.right")
                }
                .disabled(!player.hasNext)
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
                Text("\(player.activeSoundCount) activos")
                    .font(.texto(11))
                    .foregroundStyle(Color.textoSecundario)
                    .fixedSize()
            }

            if let ambiences = player.template?.ambiences.indices {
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
                    Text(timerStatus)
                        .font(.texto(11))
                        .monospacedDigit()
                }
                .foregroundStyle(Color.cafeOscuro)
            }

            HStack(spacing: 8) {
                ForEach(PlayerViewModel.timerOptions, id: \.self) { minutes in
                    FilterChip(title: minutes == 60 ? "1 h" : "\(minutes) min",
                               isSelected: template.timer.duration == minutes) {
                        player.setTimer(minutes: minutes)
                    }
                    .environment(\.colorScheme, .light)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.amarillo.opacity(0.6), in: RoundedRectangle(cornerRadius: 20))
    }

    // Ayudas
    private var timerStatus: String {
        if player.sessionFinished { return "¡Sesión completada! Pulsa play para otra." }
        guard let remaining = player.timerRemaining else {
            return phaseText ?? "Sin límite de tiempo"
        }
        let text = "Quedan \(timeText(Double(remaining)))"
        return phaseText.map { "\(text) · \($0)" } ?? text
    }

    private var phaseText: String? {
        guard let phase = player.phase else { return nil }
        return "\(phase.isRest ? "Descanso" : "Enfoque") \(timeText(Double(phase.secondsLeft)))"
    }

    /// En el Reproductor el slider muestra el volumen real: un sonido apagado se ve en 0 %
    /// y al subirlo se enciende.
    private func effectiveVolume(_ index: Int) -> Binding<Ambience> {
        Binding(
            get: {
                guard let ambiences = player.template?.ambiences, ambiences.indices.contains(index) else {
                    return Ambience(id: "", name: "", icon: "speaker")
                }
                var shown = ambiences[index]
                if !shown.isOn { shown.volume = 0 }
                return shown
            },
            set: { newValue in
                guard let count = player.template?.ambiences.count, index < count else { return }
                var changed = newValue
                changed.isOn = newValue.volume > 0
                player.template?.ambiences[index] = changed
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
        .environmentObject(PlayerViewModel())
}
