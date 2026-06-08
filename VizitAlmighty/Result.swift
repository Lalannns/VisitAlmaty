//
//  Result.swift
//  VizitAlmighty
//
//  Created by Allan Auezkhan on 08.06.2026.
//

import Foundation

struct Result: Codable {
    let query: Query
}

struct Query: Codable {
    let pages: [Int: Page]
}

struct Page: Codable, Comparable {
    let pageid: Int
    let title: String
    let terms: [String: [String]]?
    
    var description: String {
        terms?["description"]?.first ?? "No info"
    }
    
    static func <(lhs:Page, rhs:Page) -> Bool {
        lhs.title < rhs.title
    }
}
