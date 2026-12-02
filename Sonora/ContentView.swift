import SwiftUI

/// Pestañas de la app. Se usan para saltar al Reproductor al pulsar play.
enum AppTab {
    case home, player, templates, settings
}

/// Pestañas principales. Cada una tiene su propio NavigationStack.
struct ContentView: View {
    @EnvironmentObject private var store: TemplateStore
    @EnvironmentObject private var player: PlayerViewModel
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false
    @AppStorage(StorageKeys.masterVolume) private var masterVolume = 0.76
    @AppStorage(StorageKeys.resumeLastSession) private var resumeLastSession = true
    @AppStorage(StorageKeys.lastTemplateID) private var lastTemplateID = ""
    @AppStorage(StorageKeys.nightMode) private var nightMode = false
    @State private var selectedTab = AppTab.home

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack { HomeView(selectedTab: $selectedTab) }
                .tabItem { Label("Inicio", systemImage: "house") }
                .tag(AppTab.home)

            NavigationStack { PlayerView() }
                .tabItem { Label("Reproductor", systemImage: "play") }
                .tag(AppTab.player)

            NavigationStack { TemplateListView(selectedTab: $selectedTab) }
                .tabItem { Label("Plantillas", systemImage: "square.grid.2x2") }
                .tag(AppTab.templates)

            NavigationStack { SettingsView() }
                .tabItem { Label("Ajustes", systemImage: "gearshape") }
                .tag(AppTab.settings)
        }
        .tint(.accion)
        // Apariencia nocturna: encendida fuerza el modo oscuro; apagada sigue al iPhone (nil).
        .preferredColorScheme(nightMode ? .dark : nil)
        // Al abrir la app: prepara la última plantilla y, si el ajuste lo pide, la pone a sonar.
        .onAppear {
            player.masterVolume = masterVolume
            guard player.template == nil, let last = store.template(withID: lastTemplateID) else { return }
            if resumeLastSession {
                player.start(last, restart: true)
            } else {
                player.load(last)
            }
        }
        .onChange(of: masterVolume) { player.masterVolume = masterVolume }
        // El reproductor y el store se mantienen al día en ambos sentidos.
        .onChange(of: store.templates) { player.refresh(from: store.templates) }
        .onChange(of: player.template) { player.save(to: store) }
        // La bienvenida se muestra mientras no se haya visto (o si se pide repetirla en Ajustes).
        .fullScreenCover(isPresented: Binding(
            get: { !hasSeenOnboarding },
            set: { hasSeenOnboarding = !$0 }
        )) {
            OnboardingView()
                .preferredColorScheme(nightMode ? .dark : nil)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(TemplateStore())
        .environmentObject(PlayerViewModel())
}
