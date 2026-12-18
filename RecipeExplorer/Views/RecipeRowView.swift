import SwiftUI

struct RecipeImage: View {

    let imageURL: String

    var body: some View {
        AsyncImage(url: URL(string: imageURL)) { phase in
            switch phase {

            case .empty:
                ZStack {
                    Color.gray.opacity(0.12)
                    ProgressView()
                }

            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()

            case .failure:
                placeholder

            @unknown default:
                placeholder
            }
        }
        .clipped()
    }

    private var placeholder: some View {
        ZStack {
            Color.orange.opacity(0.1)

            Image(systemName: "fork.knife")
                .font(.title)
                .foregroundStyle(.orange)
        }
    }
}

struct RecipeRowView: View {

    let name: String
    let image: String
    let cuisine: String
    let difficulty: String
    let rating: Double

    private var difficultyColor: Color {
        switch difficulty.lowercased() {
        case "easy":
            return .green
        case "medium":
            return .orange
        case "hard":
            return .red
        default:
            return .gray
        }
    }

    var body: some View {

        HStack(spacing: 14) {

            RecipeImage(imageURL: image)
                .frame(width: 95, height: 95)
                .clipShape(
                    RoundedRectangle(cornerRadius: 14)
                )

            VStack(alignment: .leading, spacing: 8) {

                Text(name)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                Label(cuisine, systemImage: "globe")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                HStack(spacing: 8) {

                    Text(difficulty)
                        .font(.caption.bold())
                        .foregroundStyle(difficultyColor)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(
                            difficultyColor.opacity(0.12)
                        )
                        .clipShape(Capsule())

                    HStack(spacing: 4) {

                        Image(systemName: "star.fill")
                            .foregroundStyle(.orange)

                        Text(String(format: "%.1f", rating))
                            .foregroundStyle(.primary)
                    }
                    .font(.caption.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(Color.orange.opacity(0.1))
                    .clipShape(Capsule())
                }
            }

            Spacer(minLength: 0)
        }
        .padding(.vertical, 8)
    }
}
