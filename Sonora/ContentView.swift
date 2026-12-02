import SwiftUI

/// Pestañas de la app. Se usan para saltar al Reproductor al pulsar play.
enum AppTab {
    case home, player, templates, settings
}

/// Pestañas principales. Cada una tiene su propio NavigationStack.
struct ContentView: View {
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false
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
        // La bienvenida se muestra mientras no se haya visto (o si se pide repetirla en Ajustes).
        .fullScreenCover(isPresented: Binding(
            get: { !hasSeenOnboarding },
            set: { hasSeenOnboarding = !$0 }
        )) {
            OnboardingView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(TemplateStore())
}
