//
//  NetworkManager.swift
//  SwiftUI_Oct21
//
//  Created by Koushik Reddy Kambham on 10/22/25.
//

import SwiftUI

protocol Network {
    func fetchData<T: Decodable>(urlString: String) async -> T?
    func fetchImageData(url: String) async -> ArtImageID
}

class NetworkManager : Network {
    static let shared = NetworkManager()
    
    private init() {}
    
    func fetchData<T: Decodable>(urlString: String) async -> T? {
        guard let url = URL(string: urlString) else {
            print("invalid url")
            return nil
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let fetchedData = try JSONDecoder().decode(T.self, from: data)
            return fetchedData
        }
        catch {
            print("unable to decode daata")
            return nil
        }
    }
    
    func fetchImageData(url: String) async -> ArtImageID {
            guard let url = URL(string: url) else {
                print("Invalid URL")
                return ArtImageID(imageID: "")
            }
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let decoder = JSONDecoder()
                let fetchedData = try decoder.decode(ArtDetailResponse.self, from: data)
                return fetchedData.data
            }
            catch {
                print("Error fetching/parsing the data")
                return ArtImageID(imageID: "")
            }
        }
}
