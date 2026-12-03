//
//  TemplateCard.swift
//  Sonora
//

import SwiftUI

/// Tarjeta de una plantilla.
struct TemplateCard: View {
    let template: Template
    var isPlaying = false            // Muestra pausa si esta plantilla está sonando.
    let onPlay: () -> Void
    let onFavorite: () -> Void
    let onDuplicate: () -> Void
    let onDelete: () -> Void

    private var subtitle: String {
        let music = template.playlist.first?.title ?? "Sin canciones"
        let sounds = template.ambiences
            .filter { $0.isOn && $0.volume > 0 }
            .sorted { $0.volume > $1.volume }
            .prefix(2)
            .map(\.name)
            .joined(separator: " + ")
        return sounds.isEmpty ? music : "\(music) · \(sounds)"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            cover

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(template.name)
                        .font(.titulo(15))
                        .foregroundStyle(Color.textoPrincipal)
                        .lineLimit(1)
                    Text(subtitle)
                        .font(.texto(10))
                        .foregroundStyle(Color.textoSecundario)
                        .lineLimit(1)
                }
                Spacer(minLength: 4)
                Button(action: onFavorite) {
                    Image(systemName: template.isFavorite ? "heart.fill" : "heart")
                        .foregroundStyle(template.isFavorite ? Color.corazon : Color.textoPrincipal)
                }
                .accessibilityLabel(template.isFavorite ? "Quitar de favoritas" : "Marcar como favorita")
            }
            .padding(.horizontal, 4)

            Divider()

            HStack {
                NavigationLink(value: template) {
                    Label("Editar", systemImage: "pencil")
                        .font(.texto(11, .medium))
                }
                Spacer()
                Divider().frame(height: 16)
                Spacer()
                Button(action: onDuplicate) {
                    Image(systemName: "plus.square.on.square")
                }
                .accessibilityLabel("Duplicar")
                Spacer()
                Divider().frame(height: 16)
                Spacer()
                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .foregroundStyle(Color.corazon)
                }
                .accessibilityLabel("Eliminar")
            }
            .font(.system(size: 13))
            .foregroundStyle(Color.textoPrincipal)
            .padding(.horizontal, 6)
        }
        .padding(8)
        .padding(.bottom, 4)
        .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 22))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
        .buttonStyle(.plain)
    }

    // Color e ícono del propósito, arcos decorativos y botón de play.
    private var cover: some View {
        ZStack(alignment: .bottomTrailing) {
            template.purpose.color

            // Arcos decorativos.
            ZStack {
                Circle().stroke(.white.opacity(0.45), lineWidth: 2).frame(width: 90)
                Circle().stroke(.white.opacity(0.45), lineWidth: 2).frame(width: 60)
            }
            .offset(x: -45, y: 45)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)

            Image(systemName: template.purpose.icon)
                .font(.system(size: 28, weight: .light))
                .foregroundStyle(Color.cafeOscuro)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            Button(action: onPlay) {
                Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 11))
                    .foregroundStyle(.white)
                    .frame(width: 30, height: 30)
                    .background(Color.cafeOscuro, in: Circle())
            }
            .padding(8)
            .accessibilityLabel(isPlaying ? "Pausar \(template.name)" : "Reproducir \(template.name)")
        }
        .frame(height: 112)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
