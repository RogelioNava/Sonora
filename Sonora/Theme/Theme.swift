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
    /// Rosa suave del prototipo para favoritas y eliminar (no está en la paleta).
    static let corazon = Color(red: 0.77, green: 0.52, blue: 0.48)
    /// Café del texto en modo claro (#5F4337), fijo para ir sobre los colores de propósito, que no cambian de noche.
    static let cafeOscuro = Color(red: 0.37, green: 0.26, blue: 0.22)

    /// Color a partir de un texto "#RRGGBB" (los vinilos del JSON). Si el texto no es válido, queda gris.
    init(hex: String) {
        let digits = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        guard digits.count == 6, let value = UInt64(digits, radix: 16) else {
            self = .gray
            return
        }
        self.init(
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255
        )
    }
}

/// Color e ícono de cada propósito, como en las tarjetas del prototipo.
extension Template.Purpose {
    var color: Color {
        switch self {
        case .estudio: .salvia
        case .descanso: .durazno
        case .sueno: .cielo
        }
    }

    var icon: String {
        switch self {
        case .estudio: "cup.and.saucer"
        case .descanso: "sun.max"
        case .sueno: "cloud.rain"
        }
    }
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
