//
//  ArtViewModel.swift
//  Picasso-SwiftUI
//
//  Created by Koushik Reddy Kambham on 10/23/25.
//

import Combine
import Foundation

@MainActor
class ArtViewModel: ObservableObject {
    
    var networkObj: Network
    @Published var artworks: [ArtSearchItem] = []
    @Published var imageIDs: [ArtImageID] = []
    
    init(networkObj: Network) {
        self.networkObj = networkObj
    }
    
    func loadData() async {
        if let searchResponse: ArtSearchResponse = await networkObj.fetchData(urlString: Server.endPoint.rawValue) {
            self.artworks = searchResponse.data
        } else {
            print("Failed to fetch artworks list")
        }
    }
    
    func loadImageIDs() async {
        for artwork in artworks {
            let imageData = await networkObj.fetchImageData(url: artwork.apiLink)
            self.imageIDs.append(imageData)
        }
    }
}
