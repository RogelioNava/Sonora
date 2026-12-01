//
//  RoomView.swift
//  Sonora
//

import SwiftUI

/// Habitación Lo-Fi: el ambiente, el reproductor y el acceso al temporizador.
struct RoomView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Habitación Lo-Fi",
                systemImage: "music.note.house",
                description: Text("Aquí se verá el ambiente, el reproductor y el temporizador.")
            )
            .navigationTitle("Habitación")
            .toolbar {
                NavigationLink {
                    TemplateSettingsView()
                } label: {
                    Label("Configurar plantilla", systemImage: "slider.horizontal.3")
                }
            }
        }
    }
}

#Preview {
    RoomView()
}
