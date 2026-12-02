//
//  SettingsView.swift
//  Sonora
//

import SwiftUI

/// Configuración: cuenta local, sonido, preferencias y la sección Sonora.
struct SettingsView: View {
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false

    var body: some View {
        List {
            Text("Aquí ajustarás el volumen general y tus preferencias.")
                .foregroundStyle(Color.textoSecundario)

            Section("Sonora") {
                NavigationLink("Acerca de Sonora") {
                    AboutView()
                }

                // Al volver a false, ContentView muestra otra vez la bienvenida.
                Button("Ver bienvenida") {
                    hasSeenOnboarding = false
                }
            }
        }
        .navigationTitle("Configuración")
    }
}

#Preview {
    NavigationStack { SettingsView() }
}
