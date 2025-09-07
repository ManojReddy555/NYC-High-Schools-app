//
//  APIService.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case requestFailed
    case decodingError
}

protocol APIServiceProtocol {
    func fetchSchools() async throws -> [SchoolModel]
    func fetchSATScores() async throws -> [SchoolDeatilsModel]
}

class APIService: APIServiceProtocol {
    func fetchSchools() async throws -> [SchoolModel] {
        return try await NetworkManager.shared.fetch(from: AppEndpoint.schoolsURL, type: [SchoolModel].self)
    }
    
    func fetchSATScores() async throws -> [SchoolDeatilsModel] {
        return try await NetworkManager.shared.fetch(from: AppEndpoint.satURL, type: [SchoolDeatilsModel].self)
    }
}
