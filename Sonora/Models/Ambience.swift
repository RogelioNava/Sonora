//
//  Ambience.swift
//  Sonora
//

import Foundation

/// Capa de sonido ambiental con su volumen en la mezcla.
struct Ambience: Identifiable, Hashable {
    let name: String
    let sound: Asset
    var background: Asset?
    var volume = 0.5                 // 0…1

    var id: String { sound.id }

    // Mismo orden que Asset.ambientLayers.
    static let catalog = zip(["Lluvia", "Café", "Bosque", "Viento", "Vinilo"], Asset.ambientLayers)
        .map { Ambience(name: $0, sound: $1) }
}
