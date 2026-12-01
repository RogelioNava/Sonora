//
//  TrackDetailView.swift
//  Parcial2
//
//  Created by iOS Lab UPMX on 10/21/26.
//

import SwiftUI

struct TrackDetailView: View {
    let track: Track
    @ObservedObject var favoriteStore: FavoriteStores

    var body: some View {
        List {
            LabeledContent("Artista", value: track.artist)
            LabeledContent("Duración", value: track.formattedDuration)
            Button {
                favoriteStore.toggle(track)
            } label: {
                if favoriteStore.contains(track) {
                    Label("Quitar de favoritos", systemImage: "heart.fill")
                } else {
                    Label("Añadir a favoritos", systemImage: "heart")
                }
            }
        }
        .navigationTitle(track.title)
    }
}
