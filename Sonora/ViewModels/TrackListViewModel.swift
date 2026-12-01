//
//  TrackListViewModel.swift
//  Parcial 2
//
//  Created by Emiliano Montes Gómez on 08/10/26.
//

import Foundation
import Combine

@MainActor
final class TrackListViewModel: ObservableObject {
    let tracks = Track.catalog

    @Published var searchText = ""

    var filteredTracks: [Track] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !query.isEmpty else {
            return tracks
        }

        return tracks.filter { track in
            track.title.localizedCaseInsensitiveContains(query)
            || track.artist.localizedCaseInsensitiveContains(query)
        }
    }
}
