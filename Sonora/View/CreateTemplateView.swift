//
//  CreateTemplateView.swift
//  Sonora
//

import SwiftUI

/// Creación: música, ambiente, temporizador, alarma y diseño de una plantilla nueva.
struct CreateTemplateView: View {
    var body: some View {
        List {
            NavigationLink("Música") {
                TrackListView()
            }
        }
        .navigationTitle("Crear plantilla")
    }
}
