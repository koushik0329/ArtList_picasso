import SwiftUI

struct ArtView: View {
    @ObservedObject var viewModel: ArtViewModel

    var body: some View {
        NavigationView {
            List(viewModel.artworks) { artwork in
                RowView(
                    id: artwork.id,
                    score: artwork.score,
                    title: artwork.title,
                    imageURL: artwork.imageURL
                )
            }
            .navigationTitle("Artworks")
            .task {
                await viewModel.loadData()
            }
        }
    }
}

struct RowView: View {
    let id: Int
    let score: Double
    let title: String
    let imageURL: String?

    var body: some View {
        VStack(alignment: .leading) {
            if let imageURL = imageURL, let url = URL(string: imageURL) {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(8)
                } placeholder: {
                    ProgressView()
                    .frame(height: 200)
                }
                .frame(height: 200)
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 200)
                    .foregroundColor(.gray)
            }

            Text(title)
                .font(.headline)

            Text("ID: \(id)")
                .font(.subheadline)

            Text("Score: \(score, specifier: "%.2f")")
                .font(.subheadline)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    ArtView(viewModel: ArtViewModel(networkObj: NetworkManager.shared))
}
