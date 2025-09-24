//
//  ContentView.swift
//  LocationMapKit
//
//  Created by BizMagnets on 22/09/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    @StateObject private var viewModel = MapViewModel()
    
    var body: some View {
        ZStack {
            Map(initialPosition: viewModel.initialCameraPosition) {
                // Map Annotations
                ForEach(viewModel.mapItems) { mapItem in
                    Annotation(mapItem.location.name, coordinate: mapItem.location.coordinate, anchor: .bottom) {
                        MapAnnotationView(location: mapItem.location) {
                            viewModel.showLookAround(for: mapItem.location)
                        } onGetDirections: {
                            viewModel.getDirections(to: mapItem.location)
                        }
                    }
                }
                
                // User Location
                UserAnnotation()
                
                // Route Polyline
                if let polyline = viewModel.mapPolyline {
                    polyline
                        .stroke(Color.orange.gradient, lineWidth: 4)
                }
            }
            .tint(.pink)
            .onAppear {
                viewModel.onAppear()
            }
            .mapControls {
                MapUserLocationButton()
                MapCompass()
                MapPitchToggle()
                MapScaleView()
            }
            .mapStyle(.imagery(elevation: .realistic))
            .lookAroundViewer(
                isPresented: $viewModel.isShowingLookAround,
                initialScene: viewModel.lookAroundScene?.scene
            )
            
            // Loading Indicator
            if viewModel.isLoading {
                VStack {
                    ProgressView()
                        .scaleEffect(1.5)
                    Text("Loading...")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
            }
            
            // Error Message
            if let errorMessage = viewModel.errorMessage {
                VStack {
                    Spacer()
                    HStack {
                        Image(systemName: "exclamationmark.triangle")
                        Text(errorMessage)
                        Spacer()
                        Button("Dismiss") {
                            viewModel.errorMessage = nil
                        }
                    }
                    .padding()
                    .background(.red.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
                    .foregroundColor(.red)
                }
                .padding()
            }
        }
    }
}

// MARK: - Map Annotation View
struct MapAnnotationView: View {
    let location: LocationModel
    let onLookAround: () -> Void
    let onGetDirections: () -> Void
    
    var body: some View {
        Image(systemName: location.systemImage)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .foregroundStyle(Color.white)
            .frame(width: 20, height: 20)
            .padding(7)
            .background(colorForLocation.gradient, in: .circle)
            .contextMenu {
                Button("Open Look Around", systemImage: "binoculars") {
                    onLookAround()
                }
                Button("Get Directions", systemImage: "arrow.turn.down.right") {
                    onGetDirections()
                }
            }
    }
    
    private var colorForLocation: Color {
        switch location.color {
        case "red": return .red
        case "green": return .green
        case "blue": return .blue
        default: return .gray
        }
    }
}

#Preview {
    ContentView()
}
