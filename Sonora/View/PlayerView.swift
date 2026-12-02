//
//  PlayerView.swift
//  Sonora
//

import SwiftUI

/// Reproductor: Rincón Lo-Fi, canción actual, mezcla de sonidos y temporizador.
struct PlayerView: View {
    var body: some View {
        ContentUnavailableView(
            "Reproductor",
            systemImage: "play.circle",
            description: Text("Aquí sonará tu plantilla: música, sonidos del ambiente y temporizador.")
        )
        .navigationTitle("Reproductor")
        .toolbar {
            // Lápiz del prototipo: edita la plantilla que está sonando.
            NavigationLink {
                TemplateEditorView(isEditing: true)
            } label: {
                Label("Editar ambiente", systemImage: "pencil")
            }
        }
    }
}

#Preview {
    NavigationStack { PlayerView() }
}
