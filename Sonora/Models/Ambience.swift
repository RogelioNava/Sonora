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

    // Se oye: encendido y con volumen.
    var isAudible: Bool { isOn && volume > 0 }

    // Archivo de audio.
    var sound: Asset { Asset(id: id, ext: "m4a") }
}
