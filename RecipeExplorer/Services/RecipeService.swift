import Foundation

enum RecipeServiceError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(Int)
    case networkError(String)
    case decodingError

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The recipe API URL is invalid."
        case .invalidResponse:
            return "Invalid response from the server."
        case .httpError(let code):
            return "Server returned HTTP error \(code)."
        case .networkError(let message):
            return "Network error: \(message)"
        case .decodingError:
            return "Unable to decode recipe data."
        }
    }
}

struct RecipeService {

    func fetchRecipes() async throws -> [Recipe] {

        guard let url = URL(
            string: "https://dummyjson.com/recipes"
        ) else {
            throw RecipeServiceError.invalidURL
        }

        let result: (Data, URLResponse)

        do {
            result = try await URLSession.shared.data(from: url)
        } catch {
            throw RecipeServiceError.networkError(
                error.localizedDescription
            )
        }

        let (data, response) = result

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RecipeServiceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw RecipeServiceError.httpError(
                httpResponse.statusCode
            )
        }

        do {
            let decoded = try JSONDecoder().decode(
                RecipeResponse.self,
                from: data
            )

            return decoded.recipes
        } catch {
            throw RecipeServiceError.decodingError
        }
    }
}
