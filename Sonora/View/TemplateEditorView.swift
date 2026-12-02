//
//  TemplateEditorView.swift
//  Sonora
//

import SwiftUI

/// Nuevo ambiente / Editar ambiente: el mismo formulario en dos modos.
struct TemplateEditorView: View {
    @EnvironmentObject private var store: TemplateStore
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel: TemplateEditorViewModel

    /// Sin plantilla abre "Nuevo ambiente"; con plantilla, "Editar ambiente".
    init(template: Template? = nil) {
        _viewModel = StateObject(wrappedValue: TemplateEditorViewModel(template: template))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                vinylHeader
                nameSection
                purposeSection
                musicSection
                soundsSection
                timerSection

                PrimaryButton(
                    title: viewModel.isEditing ? "Guardar cambios" : "Guardar mi ambiente",
                    systemImage: "heart",
                    isEnabled: viewModel.canSave
                ) {
                    viewModel.save(to: store)
                    dismiss()
                }
            }
            .padding(20)
        }
        .background(Color.fondo)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(viewModel.isEditing ? "Editar ambiente" : "Nuevo ambiente")
                    .font(.titulo(20))
                    .foregroundStyle(Color.marca)
            }
        }
        .toolbar(.hidden, for: .tabBar)
        .onAppear {
            viewModel.loadCatalog(ambiences: store.ambiences, vinyls: store.vinyls)
        }
    }

    // MARK: - Secciones

    private var vinylHeader: some View {
        VStack(spacing: 12) {
            VinylView(vinyl: viewModel.draft.vinyl)
            Text("Haz de este rincón algo muy tuyo")
                .font(.custom("Lora-Regular", size: 12).italic())
                .foregroundStyle(Color.cafeOscuro)

            // Selector de vinilo: un círculo por diseño; el elegido lleva un anillo.
            HStack(spacing: 14) {
                ForEach(store.vinyls) { vinyl in
                    Button {
                        viewModel.draft.vinyl = vinyl
                    } label: {
                        Circle()
                            .fill(Color(hex: vinyl.discHex))
                            .overlay { Circle().fill(Color(hex: vinyl.labelHex)).frame(width: 10) }
                            .frame(width: 30, height: 30)
                            .padding(3)
                            .overlay {
                                Circle().stroke(Color.cafeOscuro,
                                                lineWidth: viewModel.draft.vinyl.id == vinyl.id ? 2 : 0)
                            }
                    }
                    .accessibilityLabel("Vinilo \(vinyl.name)")
                    .accessibilityAddTraits(viewModel.draft.vinyl.id == vinyl.id ? .isSelected : [])
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(viewModel.draft.purpose.color.opacity(0.7), in: RoundedRectangle(cornerRadius: 28))
    }

    /// Propósito del PRD: cambia el color y el ícono de la plantilla.
    private var purposeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("PROPÓSITO")
                .font(.texto(11, .semiBold))
                .tracking(1.5)
                .foregroundStyle(Color.textoSecundario)
            HStack(spacing: 8) {
                ForEach(Template.Purpose.allCases, id: \.self) { purpose in
                    FilterChip(title: purpose.rawValue,
                               systemImage: purpose.icon,
                               isSelected: viewModel.draft.purpose == purpose) {
                        viewModel.draft.purpose = purpose
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var nameSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("NOMBRE DE LA PLANTILLA")
                .font(.texto(11, .semiBold))
                .tracking(1.5)
                .foregroundStyle(Color.textoSecundario)

            HStack {
                TextField("Mi rincón tranquilo", text: $viewModel.draft.name)
                    .font(.titulo(16))
                    .foregroundStyle(Color.textoPrincipal)
                    .onChange(of: viewModel.draft.name) {
                        viewModel.limitName()
                    }
                Text("\(viewModel.draft.name.count)/\(TemplateStore.nameLimit)")
                    .font(.texto(11))
                    .foregroundStyle(Color.textoSecundario)
                    .monospacedDigit()
            }
            .padding(16)
            .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 16))

            if !viewModel.canSave {
                Text("Ponle un nombre a tu ambiente para guardarlo.")
                    .font(.texto(12))
                    .foregroundStyle(Color.corazon)
            }
        }
    }

    private var musicSection: some View {
        VStack(spacing: 12) {
            SectionHeader(label: "Música", title: "Elige una melodía")

            ForEach(viewModel.draft.playlist) { track in
                HStack {
                    TrackRowView(track: track)
                    Spacer()
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(Color.accion)
                }
                .padding(12)
                .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 16))
            }

            NavigationLink {
                TrackSearchView(playlist: $viewModel.draft.playlist)
            } label: {
                Label(viewModel.draft.playlist.isEmpty ? "Buscar canciones" : "Agregar o cambiar canciones",
                      systemImage: "magnifyingglass")
                    .font(.texto(14, .semiBold))
                    .foregroundStyle(Color.textoPrincipal)
                    .frame(maxWidth: .infinity)
                    .padding(14)
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.accion, style: StrokeStyle(lineWidth: 1.5, dash: [5]))
                    }
            }
        }
    }

    private var soundsSection: some View {
        VStack(spacing: 10) {
            SectionHeader(label: "Ambiente", title: "Mezcla tus sonidos")

            if viewModel.draft.ambiences.isEmpty {
                Text("No pudimos cargar los sonidos.")
                    .font(.texto(13))
                    .foregroundStyle(Color.textoSecundario)
            }
            ForEach($viewModel.draft.ambiences) { $ambience in
                SoundRow(ambience: $ambience)
            }
        }
    }

    private var timerSection: some View {
        VStack(spacing: 12) {
            SectionHeader(label: "Descanso", title: "Temporizador y alarma")

            VStack(spacing: 0) {
                SettingRow(icon: "timer", color: .cielo, title: "Duración", subtitle: "Detener la mezcla después") {
                    Picker("Duración", selection: $viewModel.draft.timer.duration) {
                        ForEach(TemplateEditorViewModel.durations, id: \.self) { minutes in
                            Text(durationText(minutes)).tag(minutes)
                        }
                    }
                    .tint(Color.textoPrincipal)
                }

                Divider().padding(.leading, 60)

                SettingRow(icon: "repeat", color: .salvia, title: "Intervalos de enfoque",
                           subtitle: "\(FocusTimer.Interval.pomodoro.focus) min de enfoque y \(FocusTimer.Interval.pomodoro.rest) de descanso") {
                    Toggle("Intervalos de enfoque", isOn: $viewModel.usesIntervals)
                        .labelsHidden()
                }

                Divider().padding(.leading, 60)

                SettingRow(icon: "bell", color: .durazno, title: "Alarma suave", subtitle: "Campanillas al terminar") {
                    Toggle("Alarma suave", isOn: $viewModel.draft.timer.hasAlarm)
                        .labelsHidden()
                }
            }
            .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 16))
        }
    }

    private func durationText(_ minutes: Int) -> String {
        switch minutes {
        case 0: "Sin temporizador"
        case 60: "1 hora"
        default: "\(minutes) min"
        }
    }
}

#Preview {
    NavigationStack { TemplateEditorView() }
        .environmentObject(TemplateStore())
}
