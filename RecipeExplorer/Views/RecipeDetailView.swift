import SwiftUI
import SwiftData

struct RecipeDetailView: View {

    let recipe: Recipe

    @Environment(\.modelContext) private var modelContext
    @Query private var favorites: [FavoriteRecipe]

    @State private var showError = false
    @State private var errorMessage = ""

    private var isSaved: Bool {
        favorites.contains {
            $0.recipeID == recipe.id
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                RecipeImage(imageURL: recipe.image)
                    .frame(height: 240)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 16)
                    )

                Text(recipe.name)
                    .font(.largeTitle.bold())

                HStack {
                    Text(recipe.cuisine)
                    Spacer()
                    Text(recipe.difficulty)

                    Label(
                        String(format: "%.1f", recipe.rating),
                        systemImage: "star.fill"
                    )
                    .foregroundStyle(.orange)
                }
                .font(.subheadline)

                Divider()

                Text("Recipe Information")
                    .font(.title2.bold())

                informationRow(
                    "Preparation Time",
                    "\(recipe.prepTimeMinutes) min"
                )

                informationRow(
                    "Cooking Time",
                    "\(recipe.cookTimeMinutes) min"
                )

                informationRow(
                    "Servings",
                    "\(recipe.servings)"
                )

                informationRow(
                    "Calories per Serving",
                    "\(recipe.caloriesPerServing) kcal"
                )

                Divider()

                Text("Calculations")
                    .font(.title2.bold())

                informationRow(
                    "Total Time",
                    "\(recipe.totalTime) min"
                )

                informationRow(
                    "Total Calories",
                    "\(recipe.totalCalories) kcal"
                )

                Divider()

                Button {
                    addFavorite()
                } label: {
                    Label(
                        isSaved ? "Saved" : "Add to Favorites",
                        systemImage: isSaved
                            ? "heart.fill"
                            : "heart"
                    )
                    .frame(maxWidth: .infinity)
                    .padding(6)
                }
                .buttonStyle(.borderedProminent)
                .tint(.orange)
                .disabled(isSaved)

                Text("Ingredients")
                    .font(.title2.bold())

                ForEach(
                    recipe.ingredients.indices,
                    id: \.self
                ) { index in
                    Text("• \(recipe.ingredients[index])")
                }

                Divider()

                Text("Instructions")
                    .font(.title2.bold())

                ForEach(
                    recipe.instructions.indices,
                    id: \.self
                ) { index in

                    HStack(alignment: .top, spacing: 12) {

                        Text("\(index + 1).")
                            .fontWeight(.bold)
                            .foregroundStyle(.orange)

                        Text(recipe.instructions[index])
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Recipe Details")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Unable to Save", isPresented: $showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }

    private func informationRow(
        _ label: String,
        _ value: String
    ) -> some View {
        HStack {
            Text(label)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .fontWeight(.semibold)
        }
    }

    private func addFavorite() {

        guard !isSaved else { return }

        let favorite = FavoriteRecipe(recipe: recipe)

        modelContext.insert(favorite)

        do {
            try modelContext.save()
        } catch {
            modelContext.rollback()
            errorMessage = error.localizedDescription
            showError = true
        }
    }
}
