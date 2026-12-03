//
//  SectionLabel.swift
//  Sonora
//

import SwiftUI

// Etiqueta pequeña en mayúsculas sobre una sección ("MÚSICA", "PROPÓSITO").
struct SectionLabel: View {
    let text: String
    var size: CGFloat = 11

    init(_ text: String, size: CGFloat = 11) {
        self.text = text
        self.size = size
    }

    var body: some View {
        Text(text.uppercased())
            .font(.texto(size, .semiBold))
            .tracking(1.5)
            .foregroundStyle(Color.textoSecundario)
    }
}
