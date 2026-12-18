import SwiftUI
import SwiftData

@main
struct RecipeExplorerApp: App {

    var body: some Scene {

        WindowGroup {
            ContentView()
        }
        .modelContainer(for: FavoriteRecipe.self)
    }
}
