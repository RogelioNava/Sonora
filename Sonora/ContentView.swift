import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ProductListViewModel()
    @StateObject private var favoriteStore = FavoriteStores()

    var body: some View {
        TabView {
            ProductListView(viewModel: viewModel, favoriteStore: favoriteStore)
                .tabItem {
                    Label("Explorar", systemImage: "square.grid.2x2")
                }

            FavoriteView(viewModel: viewModel, favoriteStore: favoriteStore)
                .tabItem {
                    Label("Favoritos", systemImage: "heart")
                }
        }
        .task { await viewModel.loadProductsIfNeeded() }
    }
}

#Preview {
    ContentView()
}
