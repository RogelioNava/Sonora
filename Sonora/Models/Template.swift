//
//  Template.swift
//  Sonora
//

import Foundation

// Ambiente guardado para volver a usarlo sin crearlo de nuevo.
struct Template: Identifiable, Hashable, Codable {
    
    var id = UUID()
    var name: String
    var purpose: Purpose
    var playlist: [Track]
    var ambiences: [Ambience]        // Varias capas suenan a la vez.
    var timer: FocusTimer
    var vinyl: Vinyl                 // Color del vinilo.
    var isFavorite = false

    // Sonidos encendidos y con volumen.
    var activeSoundCount: Int {
        ambiences.filter(\.isAudible).count
    }

    // "Piano lento · Lluvia + Vinilo": primera canción y los dos sonidos más altos.
    var summary: String {
        let music = playlist.first?.title ?? "Sin canciones"
        let sounds = ambiences
            .filter(\.isAudible)
            .sorted { $0.volume > $1.volume }
            .prefix(2)
            .map(\.name)
            .joined(separator: " + ")
        return sounds.isEmpty ? music : "\(music) · \(sounds)"
    }

    // Propósito del ambiente (para qué se usa).
    enum Purpose: String, CaseIterable, Codable {
        case estudio = "Estudio"
        case descanso = "Descanso"
        case sueno = "Sueño"
    }
}
