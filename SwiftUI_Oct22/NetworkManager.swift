//
//  NetworkManager.swift
//  SwiftUI_Oct21
//
//  Created by Koushik Reddy Kambham on 10/22/25.
//

import Foundation

protocol Network {
    func fetchData<T: Decodable>(urlString: String) async -> T?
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
}
