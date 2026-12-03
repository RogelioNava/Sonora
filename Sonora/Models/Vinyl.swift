//
//  Vinyl.swift
//  Sonora
//

import Foundation

// Apariencia del disco, dibujada en cósigo.
struct Vinyl: Identifiable, Hashable, Codable {
    let id: Int
    let name: String
    let discHex: String
    let labelHex: String

    // Disco por defecto si las opciones de color no cargan.
    static let placeholder = Vinyl(id: 0, name: "Clásico", discHex: "#4E4355", labelHex: "#F4D394")
}
