import SwiftUI

/// Selector de canciones dentro de Creación.
struct TrackListView: View {
    @StateObject private var viewModel = TrackListViewModel()

    var body: some View {
        List(viewModel.filteredTracks) { track in
            TrackRowView(track: track)
        }
        .overlay {
            if viewModel.filteredTracks.isEmpty {
                ContentUnavailableView.search(text: viewModel.searchText)
            }
        }
        .searchable(text: $viewModel.searchText, prompt: "Buscar canciones")
        .navigationTitle("Música")
    }
}
