import SwiftUI

struct TrackListView: View {
    @ObservedObject var viewModel: TrackListViewModel
    @ObservedObject var favoriteStore: FavoriteStores

    var body: some View {
        NavigationStack {
            List(viewModel.filteredTracks) { track in
                NavigationLink {
                    TrackDetailView(track: track, favoriteStore: favoriteStore)
                } label: {
                    TrackRowView(track: track, isFavorite: favoriteStore.contains(track))
                }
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
}
