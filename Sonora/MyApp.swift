import SwiftUI

@main struct MyApp: App {
    // Objetos compartidos por toda la app; las vistas los reciben con @EnvironmentObject.
    @StateObject private var templateStore = TemplateStore()
    @StateObject private var player = PlayerViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(templateStore)
                .environmentObject(player)
        }
    }
}
