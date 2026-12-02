//
//  Template.swift
//  Sonora
//

import Foundation

/// Ambiente guardado para volver a usarlo sin armarlo de nuevo.
struct Template: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var purpose: Purpose
    var playlist: [Track]
    var ambiences: [Ambience]        // varias capas a la vez (riesgo 08 del PRD)
    var timer: FocusTimer
    var vinyl: Vinyl                 // el "diseño" que se elige en Creación
    var isFavorite = false

    /// Sonidos encendidos y con volumen, para "4 sonidos".
    var activeSoundCount: Int {
        ambiences.filter { $0.isOn && $0.volume > 0 }.count
    }

    enum Purpose: String, CaseIterable, Codable {
        case estudio = "Estudio"
        case descanso = "Descanso"
        case sueno = "Sueño"
    }
}
