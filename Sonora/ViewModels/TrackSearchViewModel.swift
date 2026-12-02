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
