//
//  OnboardingView.swift
//  Sonora
//

import SwiftUI

/// Bienvenida de 3 diapositivas. Se muestra solo la primera vez que se abre la app.
struct OnboardingView: View {
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false
    @State private var page = 0

    private let slides = [
        Slide(title: "Tu refugio sonoro",
              text: "Combina música Lo-Fi con sonidos suaves para encontrar tu propio ritmo.",
              icon: "cloud.rain", color: .cielo),
        Slide(title: "Mezcla a tu manera",
              text: "Ajusta lluvia, café, bosque y vinilo hasta que todo suene justo como quieres.",
              icon: "slider.horizontal.3", color: .salvia),
        Slide(title: "Guarda tus momentos",
              text: "Crea plantillas para estudiar, trabajar o descansar y vuelve a ellas cuando quieras.",
              icon: "heart", color: .durazno),
    ]

    private var isLastPage: Bool { page == slides.count - 1 }

    var body: some View {
        VStack(spacing: 24) {
            HStack {
                Spacer()
                Button("Saltar") { finish() }
                    .font(.texto(14, .medium))
                    .foregroundStyle(Color.textoSecundario)
            }

            TabView(selection: $page) {
                ForEach(slides.indices, id: \.self) { index in
                    SlideView(slide: slides[index])
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: page)

            // Puntos de página: el actual es más ancho.
            HStack(spacing: 6) {
                ForEach(slides.indices, id: \.self) { index in
                    Capsule()
                        .fill(index == page ? Color.accion : Color.arena)
                        .frame(width: index == page ? 22 : 7, height: 7)
                }
            }
            .animation(.easeInOut, value: page)

            Button {
                if isLastPage { finish() } else { page += 1 }
            } label: {
                Label(isLastPage ? "Empezar a escuchar" : "Continuar", systemImage: "chevron.right")
                    .labelStyle(TrailingIconLabelStyle())
                    .font(.texto(16, .semiBold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.accion, in: Capsule())
            }
        }
        .padding(24)
        .background(Color.fondo)
    }

    private func finish() {
        hasSeenOnboarding = true
    }
}

/// Datos de una diapositiva.
private struct Slide {
    let title: String
    let text: String
    let icon: String
    let color: Color
}

private struct SlideView: View {
    let slide: Slide

    var body: some View {
        VStack(spacing: 20) {
            ZStack(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 32)
                    .fill(slide.color)

                // Ícono al centro dentro de dos círculos suaves.
                Circle()
                    .fill(.white.opacity(0.35))
                    .frame(width: 170)
                    .overlay {
                        Circle()
                            .fill(Color.tarjeta)
                            .frame(width: 96)
                            .overlay {
                                Image(systemName: slide.icon)
                                    .font(.system(size: 36))
                                    .foregroundStyle(Color.marca)
                            }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                Image(.marcaMilo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 90)
                    .background(Color.tarjeta, in: Circle())
                    .padding(16)
                    .accessibilityLabel("Milo, la mascota de Sonora")
            }
            .frame(maxHeight: 340)

            Text("SONORA")
                .font(.texto(12, .semiBold))
                .tracking(2)
                .foregroundStyle(Color.textoSecundario)

            Text(slide.title)
                .font(.titulo(30))
                .foregroundStyle(Color.marca)

            Text(slide.text)
                .font(.texto(15))
                .foregroundStyle(Color.textoSecundario)
                .multilineTextAlignment(.center)
        }
    }
}

/// Pone el ícono a la derecha del texto ("Continuar >").
private struct TrailingIconLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 8) {
            configuration.title
            configuration.icon
        }
    }
}

#Preview {
    OnboardingView()
}
