//
//  TemplateSettingsView.swift
//  Sonora
//

import SwiftUI

/// Configuración de plantilla: volumen, sonidos ambientales, apariencia de la habitación y preferencias.
struct TemplateSettingsView: View {
    var body: some View {
        ContentUnavailableView(
            "Configuración de plantilla",
            systemImage: "slider.horizontal.3",
            description: Text("Aquí se ajustarán el volumen, los sonidos y la apariencia.")
        )
        .navigationTitle("Configuración")
    }
}
