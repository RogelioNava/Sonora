//
//  FavouritesView.swift
//  Parcial2
//
//  Created by iOS Lab UPMX on 10/21/26.
//

import SwiftUI

struct FavoriteView: View {
    @ObservedObject var viewModel: TrackListViewModel
    @ObservedObject var favoriteStore: FavoriteStores
    
    private var favoriteTracks: [Track] {
        viewModel.tracks.filter { track in favoriteStore.contains(track) }
    }
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Favoritos")
        }
    }
    
    @ViewBuilder
    private var content: some View {
        if favoriteTracks.isEmpty {
            ContentUnavailableView("Aún no tienes favoritos", systemImage: "heart")
        } else {
            List (favoriteTracks) { track in
                NavigationLink {
                    TrackDetailView(track: track, favoriteStore: favoriteStore)
                } label : {
                    TrackRowView(track: track, isFavorite: true)
                }
                
                
            }
            .listStyle(.plain)
        }
    }
    
}
