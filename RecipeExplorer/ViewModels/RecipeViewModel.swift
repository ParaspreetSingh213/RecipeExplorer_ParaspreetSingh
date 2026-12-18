import Foundation
import Combine

enum DifficultyFilter: String, CaseIterable {
    case all = "All"
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"
}

@MainActor
final class RecipeViewModel: ObservableObject {

    @Published var recipes: [Recipe] = []
    @Published var selectedDifficulty: DifficultyFilter = .all
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = RecipeService()
    private var hasLoaded = false

    var filteredRecipes: [Recipe] {
        if selectedDifficulty == .all {
            return recipes
        }

        return recipes.filter {
            $0.difficulty.lowercased() ==
            selectedDifficulty.rawValue.lowercased()
        }
    }

    var matchingCount: Int {
        filteredRecipes.count
    }

    func loadIfNeeded() async {
        guard !hasLoaded else { return }
        await loadRecipes()
    }

    func loadRecipes() async {
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            recipes = try await service.fetchRecipes()
            hasLoaded = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
