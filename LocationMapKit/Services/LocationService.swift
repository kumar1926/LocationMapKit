//
//  LocationService.swift
//  LocationMapKit
//
//  Created by BizMagnets on 22/09/25.
//

import Foundation
import CoreLocation
import MapKit

// MARK: - Location Service Protocol
protocol LocationServiceProtocol {
    func requestLocationPermission()
    func getCurrentLocation() async -> CLLocationCoordinate2D?
    func getDirections(from source: CLLocationCoordinate2D, to destination: CLLocationCoordinate2D) async -> MKRoute?
    func getLookAroundScene(for coordinate: CLLocationCoordinate2D) async -> MKLookAroundScene?
}

// MARK: - Location Service Implementation
class LocationService: NSObject, LocationServiceProtocol, ObservableObject {
    private let locationManager = CLLocationManager()
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    
    override init() {
        super.init()
        locationManager.delegate = self
        authorizationStatus = locationManager.authorizationStatus
    }
    
    func requestLocationPermission() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func getCurrentLocation() async -> CLLocationCoordinate2D? {
        guard authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways else {
            return nil
        }
        
        let updates = CLLocationUpdate.liveUpdates()
        do {
            let update = try await updates.first { $0.location?.coordinate != nil }
            return update?.location?.coordinate
        } catch {
            print("Can't get user location: \(error.localizedDescription)")
            return nil
        }
    }
    
    func getDirections(from source: CLLocationCoordinate2D, to destination: CLLocationCoordinate2D) async -> MKRoute? {
        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: source))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: destination))
        
        do {
            let directions = try await MKDirections(request: request).calculate()
            return directions.routes.first
        } catch {
            print("Can't get directions: \(error.localizedDescription)")
            return nil
        }
    }
    
    func getLookAroundScene(for coordinate: CLLocationCoordinate2D) async -> MKLookAroundScene? {
        do {
            let request = MKLookAroundSceneRequest(coordinate: coordinate)
            if let scene = try await request.scene {
                return scene
            } else {
                print("Look Around not available for this location")
                return nil
            }
        } catch {
            print("Look Around error: \(error.localizedDescription)")
            return nil
        }
    }
}

// MARK: - CLLocationManagerDelegate
extension LocationService: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        DispatchQueue.main.async {
            self.authorizationStatus = status
        }
    }
}

