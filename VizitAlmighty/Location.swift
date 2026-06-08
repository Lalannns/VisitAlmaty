//
//  Location.swift
//  VizitAlmighty
//
//  Created by Allan Auezkhan on 07.06.2026.
//

import Foundation
import CoreLocation

struct Location: Identifiable, Codable, Equatable {
    var id: UUID
    var name: String
    var description: String
    let latitude: Double
    let longtitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longtitude)
    }
    
    
    static let example = Location(id: UUID(), name: "Dostyk Plaza", description: "Shopping mall in Almaty", latitude: 43.23, longtitude:  76.95)
    
    static func  == (lhs:Location , rhs:Location) -> Bool {
        lhs.id == rhs.id
    }
}
