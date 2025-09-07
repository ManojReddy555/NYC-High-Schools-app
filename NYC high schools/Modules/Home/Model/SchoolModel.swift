//
//  SchoolModel.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation
// MARK: - SchoolModel
struct SchoolModel: Identifiable, Codable {
    let dbn: String
    let schoolName: String
    let borough: String?
    let overviewParagraph: String?
    let phoneNumber: String?
    let website: String?
    
    var id: String { dbn }
    
    enum CodingKeys: String, CodingKey {
        case dbn
        case schoolName = "school_name"
        case borough
        case overviewParagraph = "overview_paragraph"
        case phoneNumber = "phone_number"
        case website
    }
}
