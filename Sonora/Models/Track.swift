//
//  Track.swift
//  Sonora
//

import Foundation

/// Canción de la playlist. Viene de Openverse (música de Jamendo) y se reproduce
/// por streaming desde `audioURL`: solo se guardan sus datos, nunca el audio.
struct Track: Identifiable, Hashable, Codable {
    let id: String
    let title: String
    let artist: String
    let duration: Int        // segundos
    let audioURL: URL
    let coverURL: URL?
    var volume = 1.0         // 0…1

    var formattedDuration: String {
        Duration.seconds(duration).formatted(.time(pattern: .minuteSecond))
    }
}
