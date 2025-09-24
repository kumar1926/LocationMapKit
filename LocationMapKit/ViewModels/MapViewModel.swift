//
//  MapViewModel.swift
//  LocationMapKit
//
//  Created by BizMagnets on 22/09/25.
//

import Foundation
import SwiftUI
import MapKit
import CoreLocation

// MARK: - Map View Model
@MainActor
class MapViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var mapItems: [MapItemModel] = []
    @Published var currentRoute: RouteModel?
    @Published var lookAroundScene: LookAroundModel?
    @Published var isShowingLookAround: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    // MARK: - Private Properties
    private let locationService: LocationServiceProtocol
    private let cameraPosition: MapCameraPosition
    
    // MARK: - Initialization
    init(locationService: LocationServiceProtocol = LocationService()) {
        self.locationService = locationService
        self.cameraPosition = .region(.init(
            center: .init(latitude: 37.3346, longitude: -122.0091),
            latitudinalMeters: 1300,
            longitudinalMeters: 1300
        ))
        setupMapItems()
    }
    
    // MARK: - Public Methods
    func onAppear() {
        locationService.requestLocationPermission()
    }
    
    func getDirections(to destination: LocationModel) {
        Task {
            isLoading = true
            errorMessage = nil
            
            guard let userLocation = await locationService.getCurrentLocation() else {
                errorMessage = "Unable to get your current location"
                isLoading = false
                return
            }
            
            guard let route = await locationService.getDirections(
                from: userLocation,
                to: destination.coordinate
            ) else {
                errorMessage = "Unable to get directions to \(destination.name)"
                isLoading = false
                return
            }
            
            currentRoute = RouteModel(route: route, destination: destination)
            isLoading = false
        }
    }
    
    func showLookAround(for location: LocationModel) {
        Task {
            isLoading = true
            errorMessage = nil
            
            guard let scene = await locationService.getLookAroundScene(for: location.coordinate) else {
                errorMessage = "Look Around is not available for \(location.name)"
                isLoading = false
                return
            }
            
            lookAroundScene = LookAroundModel(scene: scene, location: location)
            isShowingLookAround = true
            isLoading = false
        }
    }
    
    func clearRoute() {
        currentRoute = nil
    }
    
    func clearLookAround() {
        lookAroundScene = nil
        isShowingLookAround = false
    }
    
    // MARK: - Private Methods
    private func setupMapItems() {
        mapItems = [
            MapItemModel(location: .appleVisitorCenter),
            MapItemModel(location: .panamaPark),
            MapItemModel(location: .appleHQ)
        ]
    }
}

// MARK: - Computed Properties
extension MapViewModel {
    var initialCameraPosition: MapCameraPosition {
        return cameraPosition
    }
    
    var hasRoute: Bool {
        return currentRoute != nil
    }
    
    var hasLookAround: Bool {
        return lookAroundScene != nil
    }
    
    var mapPolyline: MapPolyline? {
        guard let route = currentRoute?.route else { return nil }
        return MapPolyline(route)
    }
}

