import SwiftUI

struct ArtView: View {
    @ObservedObject var viewModel: ArtViewModel

    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 2),
        GridItem(.flexible(), spacing: 2)
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 2) {
                    ForEach(viewModel.artworks) { artwork in
                        if let imageURL = artwork.imageURL, let url = URL(string: imageURL) {
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(minWidth: 0, maxWidth: .infinity)
                                    .frame(height: 200)
                                    .clipped()
                            } placeholder: {
                                ProgressView()
                                    .frame(height: 150)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Picasso Artworks")
            .task {
                await viewModel.loadData()
            }
        }
    }
}

#Preview {
    ArtView(viewModel: ArtViewModel(networkObj: NetworkManager.shared))
}
