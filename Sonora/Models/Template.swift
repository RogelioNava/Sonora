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
    var ambiences: [Ambience]        // Se pueden poner arias capas a la vez.
    var timer: FocusTimer
    var vinyl: Vinyl                 // Color del vinilo.
    var isFavorite = false

    // Sonidos encendidos y con volumen.
    var activeSoundCount: Int {
        ambiences.filter { $0.isOn && $0.volume > 0 }.count
    }

    // Propósito del ambiente (para qué se usa).
    enum Purpose: String, CaseIterable, Codable {
        case estudio = "Estudio"
        case descanso = "Descanso"
        case sueno = "Sueño"
    }
}
