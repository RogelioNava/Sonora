//
//  SplashView.swift
//  Sonora
//

import SwiftUI

// Con su logo y frase de bienvenida (confirmar si se queda o se va).
struct SplashView: View {
    @State private var showsTagline = false

    var body: some View {
        ZStack {
            Color(.colorSplash)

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
        .ignoresSafeArea() // Toda la pantalla.
        .environment(\.colorScheme, .light)
        .onAppear {
            withAnimation(.easeIn(duration: 0.6)) { showsTagline = true }
        }
    }
}

#Preview {
    SplashView()
}
