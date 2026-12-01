//
//  TrackRowView.swift
//  Parcial 2
//
//  Created by Emiliano Montes Gómez on 15/10/26.
//

import SwiftUI

struct TrackRowView: View {
    let track: Track
    let isFavorite: Bool

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                Text(track.title)
                    .font(.headline)
                Text("\(track.artist) · \(track.formattedDuration)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if isFavorite {
                Image(systemName: "heart.fill")
                    .foregroundStyle(.tint)
                    .accessibilityLabel("Favorita")
            }
        }
    }
}
