//
//  Vinyl.swift
//  Sonora
//

import Foundation

/// Apariencia del disco. El catálogo viene de Resources/Data/sonora.json. La portada es el propio diseño: se dibuja en código, sin imagen.
struct Vinyl: Identifiable, Hashable, Codable {
    let id: Int
    let name: String
    let discHex: String
    let labelHex: String
}
