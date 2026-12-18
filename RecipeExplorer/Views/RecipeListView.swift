import SwiftUI
import UIKit

struct RecipeListView: View {

    @StateObject private var viewModel = RecipeViewModel()

    var body: some View {

        NavigationStack {

            VStack(spacing: 12) {

                filterSection

                if viewModel.isLoading {

                    Spacer()

                    ProgressView("Loading recipes...")
                        .tint(.orange)

                    Spacer()

                } else if let error = viewModel.errorMessage {

                    Spacer()

                    VStack(spacing: 16) {

                        Image(systemName: "wifi.exclamationmark")
                            .font(.system(size: 45))
                            .foregroundStyle(.orange)

                        Text("Unable to Load Recipes")
                            .font(.title3.bold())

                        Text(error)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)

                        Button("Try Again") {
                            Task {
                                await viewModel.loadRecipes()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.orange)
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
                        .listRowSeparator(.hidden)
                        .listRowInsets(
                            EdgeInsets(
                                top: 5,
                                leading: 25,
                                bottom: 5,
                                trailing: 25
                            )
                        )
                        .listRowBackground(
                            RoundedRectangle(cornerRadius: 18)
                                .fill(
                                    Color(
                                        uiColor: .secondarySystemGroupedBackground
                                    )
                                )
                                .padding(.horizontal, 14)
                                .padding(.vertical, 4)
                        )
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .background(
                Color(uiColor: .systemGroupedBackground)
            )
            .navigationTitle("Recipe Explorer")
            .task {
                await viewModel.loadIfNeeded()
            }
        }
    }

    private var filterSection: some View {

        VStack(alignment: .leading, spacing: 14) {

            HStack {

                Label(
                    "Difficulty",
                    systemImage: "line.3.horizontal.decrease.circle"
                )
                .font(.headline)

                Spacer()

                Text("\(viewModel.matchingCount) recipes")
                    .font(.caption.bold())
                    .foregroundStyle(.orange)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(Color.orange.opacity(0.12))
                    .clipShape(Capsule())
            }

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
        }
        .padding(16)
        .background(
            Color(uiColor: .secondarySystemGroupedBackground)
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 18)
        )
        .padding(.horizontal, 14)
    }
}
