//
//  AboutView.swift
//  Sonora
//

import SwiftUI

/// Acerca de Sonora: la historia de la app y los créditos.
struct AboutView: View {
    var body: some View {
        ContentUnavailableView(
            "Acerca de Sonora",
            systemImage: "leaf",
            description: Text("Aquí contaremos nuestra pequeña historia.")
        )
        .navigationTitle("Acerca de Sonora")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { AboutView() }
}
