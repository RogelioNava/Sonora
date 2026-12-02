//
//  AboutView.swift
//  Sonora
//

import SwiftUI

/// Acerca de Sonora: la historia de la app y los créditos de la música.
struct AboutView: View {
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false

    private let values = [
        ("leaf", "Hecho con calma"),
        ("heart", "Diseñado con cariño"),
        ("moon", "Pensado para ti"),
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Color.clear
                    .frame(width: 170, height: 170)
                    .overlay {
                        Image(.marcaMilo).resizable().scaledToFill()
                    }
                    .background(Color.durazno.opacity(0.4))
                    .clipShape(Circle())
                    .overlay { Circle().stroke(Color.salvia, lineWidth: 6) }
                    .accessibilityLabel("Milo, la mascota de Sonora")

                Label("sonora", systemImage: "leaf")
                    .font(.titulo(20))
                    .foregroundStyle(Color.marca)

                Text("Un rincón para\nvolver a ti.")
                    .font(.titulo(30))
                    .foregroundStyle(Color.marca)
                    .multilineTextAlignment(.center)

                Text("Sonora nació para acompañar esos momentos pequeños en los que necesitas concentrarte, respirar o simplemente dejar que el día vaya más despacio.")
                    .font(.texto(14))
                    .foregroundStyle(Color.textoSecundario)
                    .multilineTextAlignment(.center)

                VStack(spacing: 10) {
                    ForEach(values, id: \.1) { icon, text in
                        Label(text, systemImage: icon)
                            .font(.texto(13, .semiBold))
                            .foregroundStyle(Color.textoPrincipal)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(14)
                            .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 16))
                    }
                }

                Button {
                    hasSeenOnboarding = false
                } label: {
                    Text("Conocer Sonora de nuevo")
                        .font(.texto(14, .semiBold))
                        .foregroundStyle(Color.textoPrincipal)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .overlay { Capsule().stroke(Color.arena, lineWidth: 1) }
                }

                // Créditos: las licencias Creative Commons piden reconocer a los artistas.
                Text("La música viene de Jamendo a través de Openverse, con licencias Creative Commons. Cada canción pertenece a su artista.\n\nSonido de viento: “Wind in Pine Trees, Soft Rustle, Slaley Forest” por Hear_it_use_it (Freesound), CC BY 4.0. Lluvia, café, bosque y vinilo: Freesound y Pixabay, de uso libre.")
                    .font(.texto(11))
                    .foregroundStyle(Color.textoSecundario)
                    .multilineTextAlignment(.center)

                Text("Versión 1.0 · © 2026 Sonora")
                    .font(.texto(11))
                    .foregroundStyle(Color.textoSecundario)
            }
            .padding(24)
        }
        .background(Color.fondo)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Acerca de Sonora")
                    .font(.titulo(20))
                    .foregroundStyle(Color.marca)
            }
        }
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    NavigationStack { AboutView() }
}
