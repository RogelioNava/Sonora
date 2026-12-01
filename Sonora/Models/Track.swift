//
//  Track.swift
//  Parcial 2
//
//  Created by Emiliano Montes Gómez on 23/09/26.
//

import Foundation

struct Track: Identifiable, Hashable {
    let id: Int
    let title: String
    let artist: String
    let duration: Int // segundos
    var volume = 1.0  // 0…1

    var formattedDuration: String {
        Duration.seconds(duration).formatted(.time(pattern: .minuteSecond))
    }

    // shortcut: catálogo fijo del prototipo; sustituir cuando lleguen las pistas aprobadas (musica_01…05 en la guía de assets)
    static let catalog = [
        Track(id: 1, title: "Lo-fi Beats", artist: "Sonora Sessions", duration: 198),
        Track(id: 2, title: "Dreaming", artist: "Lofi Bloom", duration: 192),
        Track(id: 3, title: "After Hours", artist: "Moon Garden", duration: 224),
        Track(id: 4, title: "Willow & Rain", artist: "Sonora Sessions", duration: 238),
        Track(id: 5, title: "Sunday Letters", artist: "Piano Tea", duration: 252),
    ]
}
