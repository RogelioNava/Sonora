//
//  TrackRowView.swift
//  Sonora
//

import SwiftUI

// Fila de una canción: portada, título y "artista · duración".
struct TrackRowView: View {
    let track: Track
    var isPreviewing = false
    var onPreview: (() -> Void)?     // Si existe, la portada es un botón para escuchar una muestra

    var body: some View {
        HStack(spacing: 12) {
            if let onPreview {
                Button(action: onPreview) {
                    cover.overlay {
                        Image(systemName: isPreviewing ? "stop.fill" : "play.fill")
                            .font(.system(size: 12))
                            .foregroundStyle(.white)
                            .frame(width: 26, height: 26)
                            .background(Color.cafeOscuro.opacity(0.75), in: Circle())
                    }
                }
                .buttonStyle(.borderless)   // Se separa este toque del resto de la fila
                .accessibilityLabel(isPreviewing ? "Detener muestra" : "Escuchar muestra de \(track.title)")
            } else {
                cover
                    .accessibilityHidden(true)
            }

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

    // La portada llega de la API (necesita internet).
    private var cover: some View {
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
    }
}
