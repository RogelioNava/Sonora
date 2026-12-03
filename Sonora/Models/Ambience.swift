//
//  Ambience.swift
//  Sonora
//

import Foundation

// Sonido ambiental.
struct Ambience: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let icon: String
    var volume = 0.5        // Volumen inicial: 50%
    var isOn = true

    // Archivo de audio.
    var sound: Asset { Asset(id: id, source: .bundle(ext: "m4a")) }
}
