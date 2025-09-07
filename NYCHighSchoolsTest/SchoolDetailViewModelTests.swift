//
//  MockAPIService.swift
//  NYCHighSchoolsTest
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation
import XCTest
@testable import NYC_high_schools

final class MockAPIService: APIServiceProtocol {
    var mockScores: [SchoolDeatilsModel] = []
    var shouldThrowError: Bool = false
    
    func fetchSchools() async throws -> [SchoolModel] {
        return []
    }
    
    func fetchSATScores() async throws -> [SchoolDeatilsModel] {
        if shouldThrowError {
            throw URLError(.badServerResponse)
        }
        return mockScores
    }
}

@MainActor
final class SchoolDetailViewModelTests: XCTestCase {
    
    func testFetchSATScore_successfulMatch() async {
        // Arrange
        let expectedDBN = "123"
        let mockScore = SchoolDeatilsModel(dbn: expectedDBN, schoolName: "Test School", mathScore: "500", readingScore: "480", writingScore: "490")
        let mockService = MockAPIService()
        mockService.mockScores = [mockScore]
        
        let viewModel = SchoolDetailViewModel(apiService: mockService)
        
        // Act
        await viewModel.fetchSATScore(for: expectedDBN)
        
        // Assert
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.error)
        XCTAssertEqual(viewModel.satScore?.dbn, expectedDBN)
        XCTAssertEqual(viewModel.satScore?.mathScore, "500")
    }
    
    func testFetchSATScore_noMatch() async {
        // Arrange
        let mockService = MockAPIService()
        mockService.mockScores = [
            SchoolDeatilsModel(dbn: "999", schoolName: "Other School", mathScore: nil, readingScore: nil, writingScore: nil)
        ]
        
        let viewModel = SchoolDetailViewModel(apiService: mockService)
        
        // Act
        await viewModel.fetchSATScore(for: "123") // DBN not in mock
        
        // Assert
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.error)
        XCTAssertNil(viewModel.satScore)
    }
    
    func testFetchSATScore_failure() async {
        // Arrange
        let mockService = MockAPIService()
        mockService.shouldThrowError = true
        
        let viewModel = SchoolDetailViewModel(apiService: mockService)
        
        // Act
        await viewModel.fetchSATScore(for: "123")
        
        // Assert
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNotNil(viewModel.error)
        XCTAssertNil(viewModel.satScore)
    }
}
