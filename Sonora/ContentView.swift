import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TrackListViewModel()
    @StateObject private var favoriteStore = FavoriteStores()

    var body: some View {
        TabView {
            TrackListView(viewModel: viewModel, favoriteStore: favoriteStore)
                .tabItem {
                    Label("Música", systemImage: "music.note.list")
                }

            FavoriteView(viewModel: viewModel, favoriteStore: favoriteStore)
                .tabItem {
                    Label("Favoritos", systemImage: "heart")
                }
        }
    }
}

#Preview {
    ContentView()
}
