import SwiftUI

struct ContentView: View {

    @State private var selectedTab = 0

    var body: some View {

        TabView(selection: $selectedTab) {

            RecipeListView()
                .tabItem {
                    Label(
                        "Recipes",
                        systemImage: "fork.knife"
                    )
                }
                .tag(0)

            FavoritesView()
                .tabItem {
                    Label(
                        "Favorites",
                        systemImage: "heart.fill"
                    )
                }
                .tag(1)
        }
        .tint(.orange)
    }
}
