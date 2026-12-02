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
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(viewModel.draft.purpose.color.opacity(0.7), in: RoundedRectangle(cornerRadius: 28))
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
                HStack(spacing: 12) {
                    settingIcon("timer", color: .cielo)
                    settingText("Duración", "Detener la mezcla después")
                    Spacer()
                    Picker("Duración", selection: $viewModel.draft.timer.duration) {
                        ForEach(TemplateEditorViewModel.durations, id: \.self) { minutes in
                            Text(minutes == 60 ? "1 hora" : "\(minutes) min").tag(minutes)
                        }
                    }
                    .tint(Color.textoPrincipal)
                }
                .padding(12)

                Divider().padding(.leading, 60)

                HStack(spacing: 12) {
                    settingIcon("bell", color: .durazno)
                    settingText("Alarma suave", "Campanillas al terminar")
                    Spacer()
                    Toggle("Alarma suave", isOn: $viewModel.draft.timer.hasAlarm)
                        .labelsHidden()
                        .tint(.accion)
                }
                .padding(12)
            }
            .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 16))
        }
    }

    // MARK: - Piezas pequeñas

    private func settingIcon(_ name: String, color: Color) -> some View {
        Image(systemName: name)
            .foregroundStyle(Color.cafeOscuro)
            .frame(width: 36, height: 36)
            .background(color, in: RoundedRectangle(cornerRadius: 10))
    }

    private func settingText(_ title: String, _ subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.texto(14, .semiBold))
                .foregroundStyle(Color.textoPrincipal)
            Text(subtitle)
                .font(.texto(11))
                .foregroundStyle(Color.textoSecundario)
        }
    }
}

#Preview {
    NavigationStack { TemplateEditorView() }
        .environmentObject(TemplateStore())
}
