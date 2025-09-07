//
//  NetworkManager.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation

final class NetworkManager {
    
    static let shared = NetworkManager() // Singleton (optional, if needed)
    private init() {}
    
    /// Generic fetch method
    func fetch<T: Decodable>(from url: URL, type: T.Type) async throws -> T {
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            if let httpResponse = response as? HTTPURLResponse {
                print("HTTP Status Code: \(httpResponse.statusCode)")
            }
            
            let decoded = try JSONDecoder().decode(T.self, from: data)
            return decoded
        } catch {
            print("Network error: \(error.localizedDescription)")
            throw error
        }
    }
}
