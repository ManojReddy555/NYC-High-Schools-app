//
//  SchoolListViewModel.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation


@MainActor
class SchoolListViewModel: ObservableObject {
    @Published var schools: [SchoolModel] = []
    @Published var isLoading = false
    @Published var error: String?
    
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol = APIService()) {
        self.apiService = apiService
    }
    
    func fetchSchools() async {
        isLoading = true
        error = nil
        do {
            schools = try await apiService.fetchSchools()
        } catch {
            self.error = "Failed to load schools: \(error.localizedDescription)"
        }
        isLoading = false
    }
}
