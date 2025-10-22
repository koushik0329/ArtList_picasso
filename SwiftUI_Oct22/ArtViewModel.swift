//
//  ArtViewModel.swift
//  SwiftUI_Oct22
//
//  Created by Koushik Reddy Kambham on 10/22/25.
//

import Combine

@MainActor
class ArtViewModel: ObservableObject {
    @Published var artworks: [ArtworkDisplay] = []
    let networkObj: Network

    init(networkObj: Network) {
        self.networkObj = networkObj
    }

    func loadData() async {
        guard let searchResponse: ArtSearchResponse = await networkObj.fetchData(urlString: Server.endPoint.rawValue) else {
            print("No data")
            return
        }

        var results: [ArtworkDisplay] = []

        await withTaskGroup(of: ArtworkDisplay?.self) { group in
            for item in searchResponse.data {
                group.addTask {
                    if let detail: ArtDetailResponse = await NetworkManager.shared.fetchData(urlString: item.apiLink),
                       let imageID = detail.data.imageID {
                        let imageURL = "https://www.artic.edu/iiif/2/\(imageID)/full/843,/0/default.jpg"
                        return ArtworkDisplay(id: item.id, score: item.score, title: item.title, imageURL: imageURL)
                    } else {
                        return ArtworkDisplay(id: item.id, score: item.score, title: item.title, imageURL: nil)
                    }
                }
            }

            for await result in group {
                if let artwork = result {
                    results.append(artwork)
                }
            }
        }

        self.artworks = results
    }
}
