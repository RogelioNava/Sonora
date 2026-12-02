//
//  SectionHeader.swift
//  Sonora
//

import SwiftUI

/// Encabezado de sección: etiqueta pequeña en mayúsculas y título en Lora ("MÚSICA / Elige una melodía").
struct SectionHeader: View {
    let label: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label.uppercased())
                .font(.texto(11, .semiBold))
                .tracking(1.5)
                .foregroundStyle(Color.textoSecundario)
            Text(title)
                .font(.titulo(22))
                .foregroundStyle(Color.textoPrincipal)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}
