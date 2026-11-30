//
//  ProductDetailView.swift
//  Parcial2
//
//  Created by iOS Lab UPMX on 10/21/26.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @ObservedObject var favoriteStore: FavoriteStores

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ProductImageView(imageURL: product.thumbnail, size: 180)
                Text(product.description)
                Button {
                    favoriteStore.toggle(product)
                } label: {
                    if favoriteStore.contains(product) {
                        Label("Quitar de favoritos", systemImage: "heart.fill")
                    } else {
                        Label("Añadir a favoritos", systemImage: "heart")
                    }
                }
            }
            .padding()
        }
        .navigationTitle(product.title)
    }
}
