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
            Color.gray.opacity(0.12)

            Image(systemName: "fork.knife")
                .font(.title)
                .foregroundStyle(.secondary)
        }
    }
}

struct RecipeRowView: View {

    let name: String
    let image: String
    let cuisine: String
    let difficulty: String
    let rating: Double

    var body: some View {
        HStack(spacing: 14) {

            RecipeImage(imageURL: image)
                .frame(width: 85, height: 85)
                .clipShape(
                    RoundedRectangle(cornerRadius: 12)
                )

            VStack(alignment: .leading, spacing: 6) {

                Text(name)
                    .font(.headline)

                Text(cuisine)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack {
                    Text(difficulty)
                        .font(.caption)
                        .foregroundStyle(.green)

                    Image(systemName: "star.fill")
                        .foregroundStyle(.orange)

                    Text(String(format: "%.1f", rating))
                        .font(.caption)
                }
            }

            Spacer()
        }
        .padding(.vertical, 5)
    }
}
