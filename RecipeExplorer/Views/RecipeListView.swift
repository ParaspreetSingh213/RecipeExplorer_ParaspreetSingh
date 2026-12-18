import SwiftUI

struct RecipeListView: View {

    @StateObject private var viewModel = RecipeViewModel()

    var body: some View {
        NavigationStack {

            VStack(spacing: 12) {

                Picker(
                    "Difficulty",
                    selection: $viewModel.selectedDifficulty
                ) {
                    ForEach(
                        DifficultyFilter.allCases,
                        id: \.self
                    ) { difficulty in

                        Text(difficulty.rawValue)
                            .tag(difficulty)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                Text(
                    "\(viewModel.matchingCount) matching recipes"
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)

                if viewModel.isLoading {

                    Spacer()

                    ProgressView("Loading recipes...")

                    Spacer()

                } else if let error = viewModel.errorMessage {

                    Spacer()

                    VStack(spacing: 15) {
                        Image(systemName: "wifi.exclamationmark")
                            .font(.largeTitle)

                        Text(error)
                            .multilineTextAlignment(.center)

                        Button("Retry") {
                            Task {
                                await viewModel.loadRecipes()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()

                    Spacer()

                } else if viewModel.filteredRecipes.isEmpty {

                    ContentUnavailableView(
                        "No Matching Recipes",
                        systemImage: "magnifyingglass",
                        description: Text(
                            "Try selecting another difficulty."
                        )
                    )

                } else {

                    List(viewModel.filteredRecipes) { recipe in

                        NavigationLink {
                            RecipeDetailView(recipe: recipe)
                        } label: {

                            RecipeRowView(
                                name: recipe.name,
                                image: recipe.image,
                                cuisine: recipe.cuisine,
                                difficulty: recipe.difficulty,
                                rating: recipe.rating
                            )
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Recipe Explorer")
            .task {
                await viewModel.loadIfNeeded()
            }
        }
    }
}
