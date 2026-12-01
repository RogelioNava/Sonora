//
//  Vinyl.swift
//  Sonora
//

import Foundation

/// Apariencia del disco. La portada es el propio diseño: se dibuja en código, sin imagen.
struct Vinyl: Identifiable, Hashable {
    let id: Int
    let name: String
    let discHex: String
    let labelHex: String

    static let catalog = [
        Vinyl(id: 1, name: "Medianoche", discHex: "#4E4355", labelHex: "#F4D394"),
        Vinyl(id: 2, name: "Salvia", discHex: "#6F8466", labelHex: "#F1F4A5"),
        Vinyl(id: 3, name: "Durazno", discHex: "#A8744F", labelHex: "#FFF7EB"),
        Vinyl(id: 4, name: "Cielo", discHex: "#5F8196", labelHex: "#FFF7EB"),
    ]
}
