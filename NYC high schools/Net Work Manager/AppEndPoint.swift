//
//  AppEndPoint.swift
//  NYC high schools
//
//  Created by Manoj Reddy on 07/09/25.
//

import Foundation

struct AppEndpoint {
    static let baseURL = "https://data.cityofnewyork.us/resource"
    
    static var schoolsURL: URL {
        URL(string: "\(baseURL)/s3k6-pzi2.json")!
    }
    
    static var satURL: URL {
        URL(string: "\(baseURL)/f9bf-2cp4.json")!
    }
}
