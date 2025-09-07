//
//  SchoolDeatilsModel.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation

// MARK: - SchoolDeatilsModel
struct SchoolDeatilsModel: Codable {
    let dbn: String
    let schoolName: String
    let mathScore: String?
    let readingScore: String?
    let writingScore: String?
    
    enum CodingKeys: String, CodingKey {
        case dbn
        case schoolName = "school_name"
        case mathScore = "sat_math_avg_score"
        case readingScore = "sat_critical_reading_avg_score"
        case writingScore = "sat_writing_avg_score"
    }
}
