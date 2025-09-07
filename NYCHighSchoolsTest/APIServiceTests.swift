//
//  NYCHighSchoolsTest.swift
//  NYCHighSchoolsTest
//
//  Created by Manoj Reddy on 07/09/25.
//

import XCTest
@testable import NYC_high_schools

final class APIServiceTests: XCTestCase {
    var apiService: APIService!
    
    override func setUp() {
        super.setUp()
        apiService = APIService()
    }
    
    func testFetchSchools() async throws {
        let schools = try await apiService.fetchSchools()
        XCTAssertFalse(schools.isEmpty, "Schools list should not be empty")
    }
    
    func testFetchSATScores() async throws {
        let scores = try await apiService.fetchSATScores()
        XCTAssertFalse(scores.isEmpty, "SAT scores list should not be empty")
    }
}
