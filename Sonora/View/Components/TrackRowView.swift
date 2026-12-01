//
//  TrackRowView.swift
//  Parcial 2
//
//  Created by Emiliano Montes Gómez on 15/10/26.
//

import SwiftUI

struct TrackRowView: View {
    let track: Track

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(track.title)
                .font(.headline)
            Text("\(track.artist) · \(track.formattedDuration)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}
