//
//  Theme.swift
//  Sonora
//
//  Colores y fuentes de la app en un solo lugar. Los colores vienen de los
//  Color Sets de Assets.xcassets/Colores y ya tienen variante nocturna.
//

import SwiftUI

extension Color {
    static let fondo = Color(.colorFondoPrincipal)
    static let tarjeta = Color(.colorTarjeta)
    static let textoPrincipal = Color(.colorTextoPrincipal)
    static let textoSecundario = Color(.colorTextoSecundario)
    static let marca = Color(.colorMarca)
    static let accion = Color(.colorAccion)
    static let salvia = Color(.colorSalvia)
    static let durazno = Color(.colorDurazno)
    static let cielo = Color(.colorCielo)
    static let amarillo = Color(.colorAmarillo)
    static let arena = Color(.colorArena)
}

extension Font {
    /// Lora para títulos.
    static func titulo(_ size: CGFloat = 28) -> Font {
        .custom("Lora-SemiBold", size: size)
    }

    /// DM Sans para el resto del texto.
    static func texto(_ size: CGFloat = 15, _ peso: PesoTexto = .regular) -> Font {
        .custom("DMSans-\(peso.rawValue)", size: size)
    }

    enum PesoTexto: String {
        case regular = "Regular"
        case medium = "Medium"
        case semiBold = "SemiBold"
        case bold = "Bold"
    }
}
