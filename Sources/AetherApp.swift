import SwiftUI

@main
struct AetherApp: App {
    var body: some Scene {
        WindowGroup {
            AetherRootView()
        }
    }
}

struct AetherRootView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            PlaceholderView(title: "Space", icon: "square.grid.2x2")
                .tabItem {
                    Label("Space", systemImage: "square.grid.2x2")
                }

            PlaceholderView(title: "Intelligence", icon: "sparkles")
                .tabItem {
                    Label("AI", systemImage: "sparkles")
                }

            PlaceholderView(title: "Control", icon: "slider.horizontal.3")
                .tabItem {
                    Label("Control", systemImage: "slider.horizontal.3")
                }

            PlaceholderView(title: "Settings", icon: "gearshape")
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
        .tint(.black)
    }
}

struct PlaceholderView: View {
    let title: String
    let icon: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 36))
            Text(title)
                .font(.title2)
                .fontWeight(.semibold)
        }
    }
}
