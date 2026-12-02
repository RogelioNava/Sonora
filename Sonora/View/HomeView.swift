//
//  HomeView.swift
//  Sonora
//

import SwiftUI

/// Inicio: Milo, el ambiente favorito, el carrusel de plantillas y "Crear un ambiente".
struct HomeView: View {
    @EnvironmentObject private var store: TemplateStore
    @EnvironmentObject private var player: PlayerViewModel
    @AppStorage(StorageKeys.lastTemplateID) private var lastTemplateID = ""
    @Binding var selectedTab: AppTab

    var body: some View {
        let featured = store.featuredTemplate(lastID: lastTemplateID)

        ScrollView {
            VStack(spacing: 22) {
                header
                favoriteCard(featured)
                actionButtons(featured)
                carousel
                createCard

                Text("“Haz espacio para lo que te hace bien.”")
                    .font(.custom("Lora-Regular", size: 13).italic())
                    .foregroundStyle(Color.textoSecundario)
                    .padding(.vertical, 8)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .background(Color.fondo)
        .navigationTitle("Inicio")          // texto del botón "atrás" en las pantallas siguientes
        .toolbar(.hidden, for: .navigationBar)
    }

    /// Pone a sonar una plantilla y abre el Reproductor.
    /// `restart: false` reanuda donde se quedó si ya era la que sonaba.
    private func play(_ template: Template, restart: Bool = false) {
        player.start(template, restart: restart)
        selectedTab = .player
    }

    // MARK: - Secciones

    private var header: some View {
        ZStack(alignment: .top) {
            // Hojas decorativas en las esquinas.
            HStack {
                Image(systemName: "leaf.fill").rotationEffect(.degrees(-30))
                Spacer()
                Image(systemName: "leaf.fill").rotationEffect(.degrees(30)).scaleEffect(x: -1)
            }
            .font(.system(size: 34))
            .foregroundStyle(Color.salvia)
            .accessibilityHidden(true)

            VStack(spacing: 10) {
                HStack(alignment: .top, spacing: 4) {
                    Text("Sonora")
                        .font(.titulo(48))
                        .foregroundStyle(Color.marca)
                    Image(systemName: "sparkle")
                        .font(.system(size: 16))
                        .foregroundStyle(Color.durazno)
                        .accessibilityHidden(true)
                }
                .padding(.top, 30)

                Text("Crea, guarda y reproduce\ntu propio ambiente lofi.")
                    .font(.texto(15))
                    .foregroundStyle(Color.textoPrincipal)
                    .multilineTextAlignment(.center)

                miloArch
            }
        }
    }

    /// Milo dentro de un arco, sobre una colina, con notas musicales a los lados.
    private var miloArch: some View {
        ZStack(alignment: .bottom) {
            Ellipse()
                .fill(Color.arena.opacity(0.45))
                .frame(height: 90)
                .offset(y: 30)

            Image(.marcaMilo)
                .resizable()
                .scaledToFit()
                .padding(12)
                .frame(width: 180, height: 200)
                .background(Color.durazno.opacity(0.35),
                            in: UnevenRoundedRectangle(topLeadingRadius: 90, bottomLeadingRadius: 20,
                                                       bottomTrailingRadius: 20, topTrailingRadius: 90))
                .accessibilityLabel("Milo, la mascota de Sonora")

            HStack {
                Image(systemName: "music.note").font(.system(size: 20))
                Spacer()
                Image(systemName: "music.note.list").font(.system(size: 26))
            }
            .foregroundStyle(Color.marca)
            .padding(.horizontal, 40)
            .padding(.bottom, 110)
            .accessibilityHidden(true)
        }
        .padding(.top, 8)
    }

    private func favoriteCard(_ template: Template?) -> some View {
        HStack(spacing: 14) {
            VinylView(vinyl: template?.vinyl ?? .placeholder,
                      size: 52)

            VStack(alignment: .leading, spacing: 4) {
                Text("Mi ambiente favorito")
                    .font(.titulo(17))
                    .foregroundStyle(Color.textoPrincipal)
                Text(template.map { "\($0.name) \($0.isFavorite ? "♡" : "")" } ?? "Aún no tienes ambientes")
                    .font(.texto(12))
                    .foregroundStyle(Color.textoSecundario)
                    .lineLimit(1)
            }

            Spacer()

            if let template {
                let isPlaying = player.isPlayingTemplate(template)
                // Si ya suena, pausa aquí mismo; si no, la pone a sonar y abre el Reproductor.
                Button {
                    isPlaying ? player.pause() : play(template)
                } label: {
                    Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                        .foregroundStyle(.white)
                        .frame(width: 46, height: 46)
                        .background(Color.cafeOscuro, in: Circle())
                }
                .accessibilityLabel(isPlaying ? "Pausar \(template.name)" : "Reproducir \(template.name)")
            }
        }
        .padding(14)
        .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 22))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
    }

    private func actionButtons(_ template: Template?) -> some View {
        HStack(spacing: 12) {
            Button {
                if let template { play(template) }
            } label: {
                Label("Reanudar", systemImage: "arrow.clockwise")
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.accion, in: Capsule())
            }

            Button {
                if let template { play(template, restart: true) }
            } label: {
                Label("Reiniciar", systemImage: "arrow.counterclockwise")
                    .foregroundStyle(Color.textoPrincipal)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.tarjeta, in: Capsule())
                    .overlay { Capsule().stroke(Color.arena, lineWidth: 1) }
            }
        }
        .font(.titulo(14))
        .disabled(template == nil)
        .opacity(template == nil ? 0.5 : 1)
    }

    private var carousel: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .bottom) {
                SectionHeader(label: "Tus rincones", title: "Plantillas guardadas")
                NavigationLink {
                    TemplateListView(selectedTab: $selectedTab)
                } label: {
                    Text("Ver todas")
                        .font(.texto(12, .semiBold))
                        .foregroundStyle(Color.accion)
                        .fixedSize()
                }
            }

            if store.templates.isEmpty {
                Text("Aquí aparecerán los ambientes que guardes.")
                    .font(.texto(13))
                    .foregroundStyle(Color.textoSecundario)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(store.templates) { template in
                            Button { play(template) } label: {
                                TemplateMiniCard(template: template)
                            }
                            .buttonStyle(.plain)
                            .accessibilityHint("Abre el Reproductor")
                        }
                    }
                }
            }
        }
    }

    private var createCard: some View {
        NavigationLink {
            TemplateEditorView()
        } label: {
            HStack(spacing: 14) {
                Image(systemName: "plus")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Color.cafeOscuro)
                    .frame(width: 44, height: 44)
                    .background(Color.amarillo, in: Circle())

                VStack(alignment: .leading, spacing: 3) {
                    Text("Crear un ambiente")
                        .font(.titulo(17))
                        .foregroundStyle(Color.textoPrincipal)
                    Text("Mezcla sonidos y hazlo tuyo")
                        .font(.texto(12))
                        .foregroundStyle(Color.textoSecundario)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(Color.textoPrincipal)
            }
            .padding(16)
            .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 22))
            .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack { HomeView(selectedTab: .constant(.home)) }
        .environmentObject(TemplateStore())
        .environmentObject(PlayerViewModel())
}
