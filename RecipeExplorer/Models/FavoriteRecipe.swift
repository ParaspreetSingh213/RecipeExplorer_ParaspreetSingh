import Foundation
import SwiftData

@Model
final class FavoriteRecipe {

    @Attribute(.unique) var recipeID: Int

    var name: String
    var image: String
    var cuisine: String
    var difficulty: String
    var rating: Double

    init(recipe: Recipe) {
        self.recipeID = recipe.id
        self.name = recipe.name
        self.image = recipe.image
        self.cuisine = recipe.cuisine
        self.difficulty = recipe.difficulty
        self.rating = recipe.rating
    }
}
