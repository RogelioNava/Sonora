//
//  PlayerViewModel.swift
//  Sonora
//

import Foundation
import Combine

/// Estado del Reproductor: plantilla activa, canción actual y controles.
// shortcut: aún sin audio; play, progreso y temporizador solo cambian la interfaz hasta la Fase 4.
@MainActor
final class PlayerViewModel: ObservableObject {
    static let timerOptions = [15, 30, 45, 60]   // minutos

    @Published var template: Template?
    @Published private(set) var currentIndex = 0
    @Published private(set) var isPlaying = false
    @Published var elapsed = 0.0                  // segundos de la canción actual

    var currentTrack: Track? {
        guard let playlist = template?.playlist, playlist.indices.contains(currentIndex) else { return nil }
        return playlist[currentIndex]
    }

    var hasPrevious: Bool { currentIndex > 0 }
    var hasNext: Bool { currentIndex + 1 < (template?.playlist.count ?? 0) }

    var activeSoundCount: Int { template?.activeSoundCount ?? 0 }

    /// Carga la plantilla activa (la última usada). Si es la misma, conserva la canción actual.
    func load(_ newTemplate: Template?) {
        if newTemplate?.id != template?.id {
            currentIndex = 0
            elapsed = 0
            isPlaying = false
        }
        template = newTemplate
        if currentTrack == nil {
            currentIndex = 0          // por si la playlist se hizo más corta al editarla
        }
    }

    // MARK: - Controles

    func togglePlay() {
        guard currentTrack != nil else { return }
        isPlaying.toggle()
    }

    func next() {
        guard hasNext else { return }
        currentIndex += 1
        elapsed = 0
    }

    func previous() {
        guard hasPrevious else { return }
        currentIndex -= 1
        elapsed = 0
    }

    func setTimer(minutes: Int) {
        template?.timer.duration = minutes
    }

    /// Guarda en el store los cambios hechos aquí (volúmenes, temporizador, favorito).
    func save(to store: TemplateStore) {
        guard let template, store.template(withID: template.id.uuidString) != template else { return }
        store.update(template)
    }
}
