//
//  TrackRowView.swift
//  Sonora
//

import SwiftUI

/// Fila de una canción: portada, título y "artista · duración".
struct TrackRowView: View {
    let track: Track

    var body: some View {
        HStack(spacing: 12) {
            // La portada llega por internet; mientras tanto (o si falla) se ve una nota musical.
            AsyncImage(url: track.coverURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Image(systemName: "music.note")
                    .foregroundStyle(Color.cafeOscuro)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.salvia)
            }
            .frame(width: 40, height: 40)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 3) {
                Text(track.title)
                    .font(.texto(14, .semiBold))
                    .foregroundStyle(Color.textoPrincipal)
                    .lineLimit(1)
                Text("\(track.artist) · \(track.formattedDuration)")
                    .font(.texto(11))
                    .foregroundStyle(Color.textoSecundario)
                    .lineLimit(1)
            }
        }
    }
}
