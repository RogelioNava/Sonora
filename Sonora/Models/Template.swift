//
//  Template.swift
//  Sonora
//

import Foundation

/// Ambiente guardado para volver a usarlo sin armarlo de nuevo.
struct Template: Identifiable, Hashable {
    var id = UUID()
    var name: String
    var purpose: Purpose
    var playlist: [Track]
    var ambiences: [Ambience]        // varias capas a la vez (riesgo 08 del PRD)
    var timer: FocusTimer
    var vinyl: Vinyl                 // el "diseño" que se elige en Creación

    enum Purpose: String, CaseIterable {
        case estudio = "Estudio"
        case descanso = "Descanso"
        case sueno = "Sueño"
    }
}
