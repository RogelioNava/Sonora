import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Inicio", systemImage: "house")
                }

            RoomView()
                .tabItem {
                    Label("Habitación", systemImage: "music.note.house")
                }
        }
    }
}

#Preview {
    ContentView()
}
