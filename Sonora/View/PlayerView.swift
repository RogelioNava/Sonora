//
//  PlayerView.swift
//  Sonora
//

import SwiftUI

/// Reproductor: Rincón Lo-Fi, canción actual, mezcla de sonidos y temporizador.
struct PlayerView: View {
    @EnvironmentObject private var store: TemplateStore
    @AppStorage(StorageKeys.lastTemplateID) private var lastTemplateID = ""

    var body: some View {
        let template = store.template(withID: lastTemplateID)

        ContentUnavailableView(
            template?.name ?? "Reproductor",
            systemImage: "play.circle",
            description: Text("Aquí sonará tu plantilla: música, sonidos del ambiente y temporizador.")
        )
        .navigationTitle("Reproductor")
        .toolbar {
            // Lápiz del prototipo: edita la plantilla que está sonando.
            if let template {
                NavigationLink {
                    TemplateEditorView(template: template)
                } label: {
                    Label("Editar ambiente", systemImage: "pencil")
                }
            }
        }
    }
}

#Preview {
    NavigationStack { PlayerView() }
        .environmentObject(TemplateStore())
}
