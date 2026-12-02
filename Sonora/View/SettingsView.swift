//
//  SettingsView.swift
//  Sonora
//

import SwiftUI

/// Configuración: cuenta local, sonido, preferencias y la sección Sonora.
/// Cada ajuste se guarda solo en UserDefaults con @AppStorage.
struct SettingsView: View {
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false
    @AppStorage(StorageKeys.masterVolume) private var masterVolume = 0.76
    @AppStorage(StorageKeys.resumeLastSession) private var resumeLastSession = true
    @AppStorage(StorageKeys.nightMode) private var nightMode = false
    @AppStorage(StorageKeys.alarmOnFinish) private var alarmOnFinish = true

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                accountCard

                group("Sonido") {
                    VStack(spacing: 4) {
                        SettingRow(icon: "speaker.wave.2", color: .cielo, title: "Volumen general") {
                            Text("\(Int(masterVolume * 100))%")
                                .font(.texto(11))
                                .foregroundStyle(Color.textoSecundario)
                                .monospacedDigit()
                        }
                        Slider(value: $masterVolume, in: 0...1)
                            .tint(.accion)
                            .padding(.leading, 60)
                            .padding(.trailing, 12)
                            .padding(.bottom, 8)
                            .accessibilityLabel("Volumen general")
                    }
                    Divider().padding(.leading, 60)
                    SettingRow(icon: "cloud.sun", color: .cielo,
                               title: "Sonidos al abrir", subtitle: "Retomar la última sesión") {
                        Toggle("Sonidos al abrir", isOn: $resumeLastSession).labelsHidden()
                    }
                }

                group("Preferencias") {
                    SettingRow(icon: "moon", color: .durazno,
                               title: "Apariencia nocturna", subtitle: "Tonos más suaves para la noche") {
                        Toggle("Apariencia nocturna", isOn: $nightMode).labelsHidden()
                    }
                    Divider().padding(.leading, 60)
                    SettingRow(icon: "bell", color: .amarillo,
                               title: "Alarma al terminar", subtitle: "Un aviso amable") {
                        Toggle("Alarma al terminar", isOn: $alarmOnFinish).labelsHidden()
                    }
                }

                group("Sonora") {
                    NavigationLink {
                        AboutView()
                    } label: {
                        SettingRow(icon: "leaf", color: .salvia,
                                   title: "Acerca de Sonora", subtitle: "Nuestra pequeña historia") {
                            Image(systemName: "chevron.right").foregroundStyle(Color.textoPrincipal)
                        }
                    }
                    Divider().padding(.leading, 60)
                    // Al volver a false, ContentView muestra otra vez la bienvenida.
                    Button {
                        hasSeenOnboarding = false
                    } label: {
                        SettingRow(icon: "eye", color: .salvia,
                                   title: "Ver bienvenida", subtitle: "Repetir el recorrido inicial") {
                            Image(systemName: "chevron.right").foregroundStyle(Color.textoPrincipal)
                        }
                    }
                }
                .buttonStyle(.plain)

                footer
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .background(Color.fondo)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Configuración")
                    .font(.titulo(22))
                    .foregroundStyle(Color.marca)
            }
        }
    }

    // MARK: - Piezas

    /// Usuario local: no hay inicio de sesión.
    private var accountCard: some View {
        HStack(spacing: 14) {
            Color.clear
                .frame(width: 110, height: 64)
                .overlay {
                    Image(.marcaMilo).resizable().scaledToFill()
                }
                .background(Color.durazno.opacity(0.4))
                .clipShape(Capsule())
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 3) {
                Text("TU CUENTA")
                    .font(.texto(10, .semiBold))
                    .tracking(1.5)
                    .foregroundStyle(Color.textoSecundario)
                Text("Invitado curioso")
                    .font(.titulo(17))
                    .foregroundStyle(Color.textoPrincipal)
                Text("Tus ambientes se guardan en este iPhone")
                    .font(.texto(10))
                    .foregroundStyle(Color.textoSecundario)
            }
            Spacer(minLength: 0)
        }
        .padding(12)
        .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 22))
        .accessibilityElement(children: .combine)
    }

    /// Grupo de ajustes: etiqueta en mayúsculas y filas dentro de una tarjeta.
    private func group<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased())
                .font(.texto(10, .semiBold))
                .tracking(1.5)
                .foregroundStyle(Color.textoSecundario)
                .padding(.leading, 14)
                .padding(.top, 12)
            content()
        }
        .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 22))
    }

    private var footer: some View {
        VStack(spacing: 8) {
            Image(.marcaMilo)
                .resizable()
                .scaledToFit()
                .frame(width: 140, height: 150)
                .background(Color.durazno.opacity(0.35),
                            in: UnevenRoundedRectangle(topLeadingRadius: 70, bottomLeadingRadius: 16,
                                                       bottomTrailingRadius: 16, topTrailingRadius: 70))
                .accessibilityHidden(true)
            Text("Sonora 1.0 · Hecho despacio")
                .font(.texto(11))
                .foregroundStyle(Color.textoSecundario)
        }
        .padding(.top, 8)
    }
}

#Preview {
    NavigationStack { SettingsView() }
}
