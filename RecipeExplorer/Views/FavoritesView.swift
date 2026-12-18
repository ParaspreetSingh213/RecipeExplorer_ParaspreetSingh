import SwiftUI
import SwiftData

struct FavoritesView: View {

    @Environment(\.modelContext) private var modelContext

    @Query(sort: \FavoriteRecipe.name)
    private var favorites: [FavoriteRecipe]

    @State private var pendingDelete: FavoriteRecipe?
    @State private var showDeleteConfirmation = false
    @State private var showError = false
    @State private var errorMessage = ""

    var body: some View {
        NavigationStack {

            Group {
                if favorites.isEmpty {

                    ContentUnavailableView(
                        "No Favorites",
                        systemImage: "heart",
                        description: Text(
                            "Save recipes to see them here."
                        )
                    )

                } else {

                    List {
                        ForEach(
                            favorites,
                            id: \.recipeID
                        ) { favorite in

                            HStack {

                                RecipeRowView(
                                    name: favorite.name,
                                    image: favorite.image,
                                    cuisine: favorite.cuisine,
                                    difficulty: favorite.difficulty,
                                    rating: favorite.rating
                                )

                                Button(role: .destructive) {
                                    pendingDelete = favorite
                                    showDeleteConfirmation = true
                                } label: {
                                    Image(systemName: "trash")
                                        .foregroundStyle(.red)
                                }
                                .buttonStyle(.borderless)
                                .accessibilityLabel("Delete favorite")
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Favorites")
            .confirmationDialog(
                "Remove this favorite?",
                isPresented: $showDeleteConfirmation,
                titleVisibility: .visible
            ) {

                Button("Delete", role: .destructive) {
                    deleteFavorite()
                }

                Button("Cancel", role: .cancel) {
                    pendingDelete = nil
                }

            } message: {
                Text("This recipe will be removed from your favorites.")
            }
            .alert("Unable to Delete", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
        }
    }

    private func deleteFavorite() {

        guard let favorite = pendingDelete else { return }

        modelContext.delete(favorite)

        do {
            try modelContext.save()
        } catch {
            modelContext.rollback()
            errorMessage = error.localizedDescription
            showError = true
        }

        pendingDelete = nil
    }
}
