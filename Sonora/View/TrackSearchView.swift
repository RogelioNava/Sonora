//
//  TrackSearchView.swift
//  Sonora
//

import SwiftUI

/// "Elige una melodía": busca canciones en Openverse.
struct TrackSearchView: View {
    @StateObject private var viewModel = TrackSearchViewModel()

    var body: some View {
        Group {
            switch viewModel.state {
            case .loading:
                LoadingView(message: "Buscando canciones…")
            case .empty:
                EmptyStateView(title: "Sin resultados",
                               message: "Prueba con otra palabra, como piano o chill.")
            case .error(let message):
                ErrorView(message: message) {
                    Task { await viewModel.search() }
                }
            case .loaded(let tracks):
                List(tracks) { track in
                    TrackRowView(track: track)
                }
            }
        }
        .searchable(text: $viewModel.searchText, prompt: "Buscar canciones")
        .onSubmit(of: .search) {
            Task { await viewModel.search() }
        }
        .task {
            await viewModel.search()
        }
        .navigationTitle("Elige una melodía")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { TrackSearchView() }
}
