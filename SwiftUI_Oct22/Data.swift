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
    let score: Double
    let title: String
    let apiLink: String

    enum CodingKeys: String, CodingKey {
        case id
        case score = "_score"
        case title
        case apiLink = "api_link"
    }
}

struct ArtDetailResponse: Decodable {
    let data: ArtDetailData
}

struct ArtDetailData: Decodable {
    let imageID: String?

    enum CodingKeys: String, CodingKey {
        case imageID = "image_id"
    }
}

struct ArtworkDisplay: Identifiable {
    let id: Int
    let score: Double
    let title: String
    let imageURL: String?
}


