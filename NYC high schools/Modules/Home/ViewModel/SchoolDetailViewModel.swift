//
//  SchoolDetailViewModel.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation

@MainActor
class SchoolDetailViewModel: ObservableObject {
    @Published var satScore: SchoolDeatilsModel?
    @Published var isLoading = false
    @Published var error: String?
    
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol = APIService()) {
        self.apiService = apiService
    }
    
    func fetchSATScore(for dbn: String) async {
        isLoading = true
        error = nil
        do {
            let scores = try await apiService.fetchSATScores()
            self.satScore = scores.first(where: { $0.dbn == dbn })
        } catch {
            self.error = "Failed to load SAT scores: \(error.localizedDescription)"
        }
        isLoading = false
    }
}
