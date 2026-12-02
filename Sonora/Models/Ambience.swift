//
//  Ambience.swift
//  Sonora
//

import Foundation

/// Capa de sonido ambiental con su volumen en la mezcla. El catálogo viene de Resources/Data/sonora.json.
struct Ambience: Identifiable, Hashable, Codable {
    let id: String           // igual al nombre del archivo: "ambiente_lluvia"
    let name: String
    let icon: String         // SF Symbol
    var volume = 0.5         // 0…1
    var isOn = true

    /// Archivo .m4a en Resources/Audio/Ambiente. Puede no existir todavía.
    var sound: Asset { Asset(id: id, source: .bundle(ext: "m4a")) }
}
