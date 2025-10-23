//
//  ArtView.swift
//  Picasso-SwiftUI
//
//  Created by Koushik Reddy Kambham on 10/23/25.
//

import SwiftUI

struct ArtView: View {
    
    @ObservedObject var viewModel: ArtViewModel
    
    private let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationView{
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(viewModel.imageIDs.indices, id: \.self) { index in
                        let imageID = viewModel.imageIDs[index].imageID
                        VStack {
                            if let imageID = imageID,
                               let url = URL(string: "https://www.artic.edu/iiif/2/\(imageID)/full/843,/0/default.jpg") {
                                AsyncImage(url: url) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 180, height: 180)
                                        .clipped()
                                        .cornerRadius(8)
                                } placeholder: {
                                    ProgressView()
                                        .frame(width: 180, height: 180)
                                }
                            }
                            
                            // Display title
                            if index < viewModel.artworks.count {
                                Text(viewModel.artworks[index].title)
                                    .font(.caption)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 4)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Picasso Arts")
            .task {
                await viewModel.loadData()
                await viewModel.loadImageIDs()
            }
        }
    }
}

#Preview {
    ArtView(viewModel: ArtViewModel(networkObj: NetworkManager.shared))
}
