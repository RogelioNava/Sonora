import SwiftUI

struct ProductListView: View {
    @ObservedObject var viewModel: ProductListViewModel
    @ObservedObject var favoriteStore: FavoriteStores

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    LoadingProductView()
                case .failed(let message):
                    ProductErrorView(message: message) {
                        Task { await viewModel.loadProducts() }
                    }
                case .empty:
                    ContentUnavailableView("No hay productos", systemImage: "shippingbox")
                case .loaded:
                    List(viewModel.filteredProducts) { product in
                        NavigationLink {
                            ProductDetailView(product: product, favoriteStore: favoriteStore)
                        } label: {
                            ProductRowView(product: product, isFavorite: favoriteStore.contains(product))
                        }
                    }
                    .overlay {
                        if viewModel.filteredProducts.isEmpty {
                            ContentUnavailableView.search(text: viewModel.searchText)
                        }
                    }
                    .searchable(text: $viewModel.searchText, prompt: "Buscar productos")
                }
            }
            .navigationTitle("Explorar")
        }
    }
}
