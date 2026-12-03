//
//  Track.swift
//  Sonora
//

import Foundation

// Canción de la playlist.
// Viene de Openverse (música de Jamendo)
// Solo se guardan sus datos.
struct Track: Identifiable, Hashable, Codable {
    let id: String
    let title: String
    let artist: String
    let duration: Int        // segundos
    let audioURL: URL
    let coverURL: URL?
    var volume = 1.0         // Volumen al 100%.

    var formattedDuration: String {
        Duration.seconds(duration).formatted(.time(pattern: .minuteSecond))
    }
}
