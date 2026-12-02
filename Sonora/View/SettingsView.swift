//
//  SettingsView.swift
//  Sonora
//

import SwiftUI

/// Configuración: cuenta local, sonido, preferencias y la sección Sonora.
// shortcut: controles estándar para probar el guardado; el diseño del prototipo llega en la Fase 3.
struct SettingsView: View {
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false
    @AppStorage(StorageKeys.masterVolume) private var masterVolume = 0.76
    @AppStorage(StorageKeys.resumeLastSession) private var resumeLastSession = true
    @AppStorage(StorageKeys.nightMode) private var nightMode = false
    @AppStorage(StorageKeys.alarmOnFinish) private var alarmOnFinish = true

    var body: some View {
        List {
            Section("Sonido") {
                VStack(alignment: .leading) {
                    Text("Volumen general: \(Int(masterVolume * 100))%")
                    Slider(value: $masterVolume, in: 0...1)
                }
                Toggle("Sonidos al abrir: retomar la última sesión", isOn: $resumeLastSession)
            }

            Section("Preferencias") {
                Toggle("Apariencia nocturna", isOn: $nightMode)
                Toggle("Alarma al terminar", isOn: $alarmOnFinish)
            }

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
        .tint(.accion)
        .navigationTitle("Configuración")
    }
}

#Preview {
    NavigationStack { SettingsView() }
}
