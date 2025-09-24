# LocationMapKit - MVVM Architecture

This iOS app demonstrates a clean MVVM (Model-View-ViewModel) architecture implementation using SwiftUI and MapKit.

## Architecture Overview

### 📁 Project Structure

```
LocationMapKit/
├── Models/
│   └── LocationModel.swift          # Data models and business entities
├── ViewModels/
│   └── MapViewModel.swift           # Business logic and state management
├── Services/
│   └── LocationService.swift        # Location services and API calls
├── Views/
│   ├── ContentView.swift            # Main view (UI layer)
│   └── MapAnnotationView.swift      # Reusable UI components
└── LocationMapKitApp.swift          # App entry point
```

### 🏗️ MVVM Components

#### **Model Layer** (`Models/`)
- **LocationModel**: Represents location data with coordinates, names, and visual properties
- **MapItemModel**: Wraps location data for map display
- **RouteModel**: Represents navigation routes
- **LookAroundModel**: Manages Look Around scenes

#### **ViewModel Layer** (`ViewModels/`)
- **MapViewModel**: 
  - Manages app state and business logic
  - Handles user interactions
  - Coordinates between View and Service layers
  - Uses `@Published` properties for reactive UI updates

#### **Service Layer** (`Services/`)
- **LocationService**: 
  - Handles location permissions
  - Manages Core Location operations
  - Provides directions and Look Around functionality
  - Implements protocol for testability

#### **View Layer** (`Views/`)
- **ContentView**: Main UI that observes ViewModel state
- **MapAnnotationView**: Reusable annotation component
- Declarative UI using SwiftUI

## 🚀 Key Features

- **Location Services**: Get user location and request permissions
- **Map Annotations**: Display custom markers with context menus
- **Directions**: Calculate and display routes between locations
- **Look Around**: Show immersive street-level imagery
- **Error Handling**: User-friendly error messages and loading states

## 🔧 Benefits of MVVM Architecture

1. **Separation of Concerns**: Clear separation between UI, business logic, and data
2. **Testability**: ViewModels can be easily unit tested
3. **Reusability**: Services and models can be reused across different views
4. **Maintainability**: Changes to one layer don't affect others
5. **Scalability**: Easy to add new features and views

## 📱 Usage

The app displays a map with predefined locations (Apple HQ, Panama Park). Users can:
- Tap annotations to see context menus
- Get directions to locations
- View Look Around scenes
- See their current location

## 🛠️ Dependencies

- SwiftUI
- MapKit
- CoreLocation

## 📋 Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

