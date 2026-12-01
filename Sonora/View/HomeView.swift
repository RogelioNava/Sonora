//
//  HomeView.swift
//  Sonora
//

import SwiftUI

/// Inicio: reanudar la última plantilla, cargar una o crear una nueva.
struct HomeView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Crear plantilla") {
                    CreateTemplateView()
                }
            }
            .navigationTitle("Inicio")
        }
    }
}

#Preview {
    HomeView()
}
