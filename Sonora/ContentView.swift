import SwiftUI

/// Pestañas principales. Cada una tiene su propio NavigationStack.
struct ContentView: View {
    @AppStorage(StorageKeys.hasSeenOnboarding) private var hasSeenOnboarding = false

    var body: some View {
        TabView {
            NavigationStack { HomeView() }
                .tabItem { Label("Inicio", systemImage: "house") }

            NavigationStack { PlayerView() }
                .tabItem { Label("Reproductor", systemImage: "play") }

            NavigationStack { TemplateListView() }
                .tabItem { Label("Plantillas", systemImage: "square.grid.2x2") }

            NavigationStack { SettingsView() }
                .tabItem { Label("Ajustes", systemImage: "gearshape") }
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
}
