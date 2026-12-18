import Foundation

struct Recipe: Codable, Identifiable {
    let id: Int
    let name: String
    let ingredients: [String]
    let instructions: [String]
    let prepTimeMinutes: Int
    let cookTimeMinutes: Int
    let servings: Int
    let difficulty: String
    let cuisine: String
    let caloriesPerServing: Int
    let image: String
    let rating: Double

    var totalTime: Int {
        prepTimeMinutes + cookTimeMinutes
    }

    var totalCalories: Int {
        caloriesPerServing * servings
    }
}

struct RecipeResponse: Codable {
    let recipes: [Recipe]
}
