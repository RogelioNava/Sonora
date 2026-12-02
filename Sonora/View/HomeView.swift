//
//  HomeView.swift
//  Sonora
//

import SwiftUI

/// Inicio: última plantilla, carrusel de plantillas y "Crear un ambiente".
struct HomeView: View {
    var body: some View {
        List {
            Text("Aquí verás tu ambiente favorito y tus rincones guardados.")
                .foregroundStyle(Color.textoSecundario)

            NavigationLink("Ver todas las plantillas") {
                TemplateListView()
            }

            NavigationLink("Crear un ambiente") {
                TemplateEditorView()
            }
        }
        .navigationTitle("Sonora")
    }
}

#Preview {
    NavigationStack { HomeView() }
}
