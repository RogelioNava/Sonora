//
//  SplashView.swift
//  Sonora
//

import SwiftUI

/// Splash: continúa la pantalla de arranque de iOS (mismo logo en el mismo lugar)
/// y añade la frase de bienvenida antes de entrar a la app.
struct SplashView: View {
    @State private var showsTagline = false

    var body: some View {
        ZStack {
            Color(.colorSplash)

            // 240 pt = tamaño natural del logo, igual que en la pantalla de arranque de iOS.
            Image(.splashLogo)
                .resizable()
                .scaledToFit()
                .frame(width: 240)
                .accessibilityLabel("Sonora")
                .overlay(alignment: .bottom) {
                    Text("Tu rincón para bajar el ritmo")
                        .font(.custom("Lora-Regular", size: 15).italic())
                        .foregroundStyle(Color.textoSecundario)
                        .fixedSize()
                        .offset(y: 40)
                        .opacity(showsTagline ? 1 : 0)
                }
        }
        // Toda la pantalla, sin márgenes de seguridad: iOS centra el logo de arranque en la
        // pantalla completa; centrarlo solo en la zona segura lo movía unos 14 pt al cambiar.
        .ignoresSafeArea()
        // Siempre en crema, como la pantalla de arranque de iOS (que no puede leer el
        // ajuste de Apariencia nocturna). Así no hay salto de color al abrir.
        .environment(\.colorScheme, .light)
        .onAppear {
            withAnimation(.easeIn(duration: 0.6)) { showsTagline = true }
        }
    }
}

#Preview {
    SplashView()
}
