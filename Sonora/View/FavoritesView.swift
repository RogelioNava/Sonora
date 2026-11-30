//
//  FavouritesView.swift
//  Parcial2
//
//  Created by iOS Lab UPMX on 10/21/26.
//

import SwiftUI

struct FavoriteView: View {
    @ObservedObject var viewModel: ProductListViewModel
    @ObservedObject var favoriteStore: FavoriteStores
    
    private var favoriteProducts: [Product] {
        viewModel.products.filter { product in favoriteStore.contains(product)
        }
    }
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Favoritos")
        }
    }
    
    @ViewBuilder
    private var content: some View {
        if viewModel.state == .idle || viewModel.state == .loading {
            LoadingProductView ()
        } else if favoriteProducts.isEmpty {
            ContentUnavailableView("Aun no tienes favoritos", systemImage: "heart")
        } else {
            List (favoriteProducts) { product in
                NavigationLink {
                    ProductDetailView(product: product, favoriteStore: favoriteStore)
                } label : {
                    ProductRowView(product: product, isFavorite: true)
                }
                
                
            }
            .listStyle(.plain)
        }
    }
    
}
