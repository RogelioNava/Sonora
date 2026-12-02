import SwiftUI

@main struct MyApp: App {
    // Un solo store para toda la app; las vistas lo reciben con @EnvironmentObject.
    @StateObject private var templateStore = TemplateStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(templateStore)
        }
    }
}
