//
//  TemplateMiniCard.swift
//  Sonora
//

import SwiftUI

// Tarjeta pequeña del carrusel "Tus rincones" (o sea, acceso rápido a plantillas).
struct TemplateMiniCard: View {
    let template: Template

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            template.purpose.color
                .frame(width: 104, height: 84)
                .overlay {
                    Image(systemName: template.purpose.icon)
                        .font(.system(size: 18, weight: .light))
                        .foregroundStyle(Color.cafeOscuro)
                        .frame(width: 44, height: 44)
                        .background(.white.opacity(0.35), in: Circle())
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))

            Text(template.name)
                .font(.titulo(13))
                .foregroundStyle(Color.textoPrincipal)
                .lineLimit(1)
            Text(template.activeSoundCount == 1 ? "1 sonido" : "\(template.activeSoundCount) sonidos")
                .font(.texto(10))
                .foregroundStyle(Color.textoSecundario)
        }
        .frame(width: 104, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}
