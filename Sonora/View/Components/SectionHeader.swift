//
//  SectionHeader.swift
//  Sonora
//

import SwiftUI

// Encabezado de sección.
struct SectionHeader: View {
    let label: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            SectionLabel(label)
            Text(title)
                .font(.titulo(22))
                .foregroundStyle(Color.textoPrincipal)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}
