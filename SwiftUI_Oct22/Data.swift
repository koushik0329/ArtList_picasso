//
//  Data.swift
//  SwiftUI_Oct22
//
//  Created by Koushik Reddy Kambham on 10/22/25.
//

import Foundation

struct ArtSearchResponse: Decodable {
    let data: [ArtSearchItem]
}

struct ArtSearchItem: Decodable, Identifiable {
    let id: Int
    let title: String
    let apiLink: String

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case apiLink = "api_link"
    }
}

struct ArtDetailResponse: Decodable {
    let data: ArtImageID
}

struct ArtImageID: Decodable {
    let imageID: String?

    enum CodingKeys: String, CodingKey {
        case imageID = "image_id"
    }
    
}




