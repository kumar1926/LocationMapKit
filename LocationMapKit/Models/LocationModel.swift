//
//  LocationModel.swift
//  LocationMapKit
//
//  Created by BizMagnets on 22/09/25.
//

import Foundation
import CoreLocation
import MapKit

// MARK: - Location Model
struct LocationModel: Identifiable, Codable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let systemImage: String
    let color: String
    
    enum CodingKeys: String, CodingKey {
        case name, systemImage, color
        case latitude, longitude
    }
    
    init(name: String, coordinate: CLLocationCoordinate2D, systemImage: String, color: String) {
        self.name = name
        self.coordinate = coordinate
        self.systemImage = systemImage
        self.color = color
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        systemImage = try container.decode(String.self, forKey: .systemImage)
        color = try container.decode(String.self, forKey: .color)
        let latitude = try container.decode(Double.self, forKey: .latitude)
        let longitude = try container.decode(Double.self, forKey: .longitude)
        coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(systemImage, forKey: .systemImage)
        try container.encode(color, forKey: .color)
        try container.encode(coordinate.latitude, forKey: .latitude)
        try container.encode(coordinate.longitude, forKey: .longitude)
    }
}

// MARK: - Map Item Model
struct MapItemModel: Identifiable {
    let id = UUID()
    let location: LocationModel
    let isUserLocation: Bool
    
    init(location: LocationModel, isUserLocation: Bool = false) {
        self.location = location
        self.isUserLocation = isUserLocation
    }
}

// MARK: - Route Model
struct RouteModel: Identifiable {
    let id = UUID()
    let route: MKRoute
    let destination: LocationModel
    
    init(route: MKRoute, destination: LocationModel) {
        self.route = route
        self.destination = destination
    }
}

// MARK: - Look Around Model
struct LookAroundModel: Identifiable {
    let id = UUID()
    let scene: MKLookAroundScene
    let location: LocationModel
    
    init(scene: MKLookAroundScene, location: LocationModel) {
        self.scene = scene
        self.location = location
    }
}

// MARK: - Predefined Locations
extension LocationModel {
    static let appleVisitorCenter = LocationModel(
        name: "Apple HQ Visitor",
        coordinate: CLLocationCoordinate2D(latitude: 37.332753, longitude: -122.005372),
        systemImage: "laptopcomputer",
        color: "red"
    )
    
    static let panamaPark = LocationModel(
        name: "Panama Park",
        coordinate: CLLocationCoordinate2D(latitude: 37.347730, longitude: -122.0018715),
        systemImage: "tree.fill",
        color: "green"
    )
    
    static let appleHQ = LocationModel(
        name: "Apple HQ",
        coordinate: CLLocationCoordinate2D(latitude: 37.3346, longitude: -122.0091),
        systemImage: "building.2",
        color: "blue"
    )
}

