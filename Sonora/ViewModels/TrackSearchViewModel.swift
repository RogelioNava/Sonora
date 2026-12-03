//
//  TrackSearchViewModel.swift
//  Sonora
//

import Foundation
import Combine

/// Búsqueda de canciones en Openverse para armar la playlist de una plantilla.
@MainActor
final class TrackSearchViewModel: ObservableObject {
    enum LoadState {
        case loading
        case loaded([Track])
        case empty
        case error(String)
    }

    @Published var state: LoadState = .loading
    @Published var searchText = ""

    private let service = OpenverseService()

    // Muestra (preview) de 15 s para escuchar una canción antes de agregarla.
    static let previewSeconds = 15.0
    @Published private(set) var previewingID: String?     // canción que suena como muestra
    @Published var previewError: String?
    private let previewAudio = AudioService()             // su propio reproductor, aparte del Reproductor
    private var previewToken = 0                          // cambia con cada muestra, para ignorar las anteriores

    init() {
        previewAudio.onMusicError = { [weak self] in
            guard let self, self.previewingID != nil else { return }
            self.previewingID = nil
            self.previewError = "No pudimos reproducir la muestra. Revisa tu conexión."
        }
    }

    /// Toca la portada: empieza la muestra, o la detiene si ya sonaba.
    func togglePreview(of track: Track) {
        if previewingID == track.id {
            stopPreview()
            return
        }
        previewToken += 1
        let token = previewToken
        previewError = nil
        previewingID = track.id

        previewAudio.loadTrack(track.audioURL)
        // Empieza a un tercio de la canción, donde ya se oye cómo suena.
        previewAudio.seek(to: Double(track.duration) * 0.3)
        let volume = UserDefaults.standard.object(forKey: StorageKeys.masterVolume) as? Double ?? 0.76
        previewAudio.fadeMusic(fadeIn: true, to: volume, seconds: 1)

        // A los 15 s baja poco a poco y se detiene, si no empezó otra muestra antes.
        Task { [weak self] in
            try? await Task.sleep(for: .seconds(Self.previewSeconds))
            guard let self, token == self.previewToken else { return }
            self.previewAudio.fadeMusic(fadeIn: false, to: 0, seconds: 1.5) { [weak self] in
                if token == self?.previewToken { self?.previewingID = nil }
            }
        }
    }

    func stopPreview() {
        previewToken += 1
        previewingID = nil
        previewAudio.stopAll()
    }

    func isAdded(_ track: Track, to playlist: [Track]) -> Bool {
        playlist.contains { $0.id == track.id }
    }

    /// Agrega la canción a la playlist, o la quita si ya estaba.
    func toggle(_ track: Track, in playlist: inout [Track]) {
        if let index = playlist.firstIndex(where: { $0.id == track.id }) {
            playlist.remove(at: index)
        } else {
            playlist.append(track)
        }
    }

    /// Busca con el texto actual; si está vacío, trae el catálogo lo-fi.
    func search() async {
        state = .loading
        do {
            let tracks = try await service.searchTracks(searchText)
            state = tracks.isEmpty ? .empty : .loaded(tracks)
        } catch let error as URLError where error.code == .notConnectedToInternet {
            state = .error("Parece que no hay conexión a internet.")
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
