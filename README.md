# MyFlyn

A production-ready Flutter application showcasing modern mobile app development practices, native platform integrations, and efficient state management.

## Features

- Tab-based campaign management with smooth animations
- Native camera permission handling for both platforms
- Responsive design with custom scaling solutions
- Clean architecture with GetX pattern

## Installation & Setup

1. Flutter Environment Setup:
   ```bash
   flutter doctor -v  # Ensure all requirements are met
   ```

2. Clone and Setup:
   ```bash
   git clone https://github.com/yourusername/myflyn.git
   cd myflyn
   flutter pub get
   ```

3. Run Configuration:
   ```bash

   flutter run 

   ```

## Project Architecture

```
lib/
├── main.dart                 # Application entry point, GetX initialization
├── src/
│   ├── controllers/         # GetX controllers for state management
│   │   ├── campaign/
│   │   │   ├── campaign_tab_controller.dart    # Handles tab switching logic
│   │   │   └── campaign_detail_controller.dart  # Manages campaign data states
│   │   └── base/
│   │       └── base_controller.dart            # Common controller functionality
│   │
│   ├── repositories/             # Data models and DTOs
│   │   ├── campaign/
│   │   │   ├── campaign_model.dart            # Campaign data structure
│   │   │   └── campaign_response.dart         # API response structure
│   │   └── responses/
│   │       ├── api_response.dart              # Generic API response wrapper
│   │       └── error_response.dart            # Error handling structure
│   │
│   ├── services/           # Core business logic and services
│   │   ├── theme_service.dart                 # Theme management with GetX
│   │   ├── permission_service.dart            # Native permission handling
│   │   └── api_service.dart                   # API communication layer
│   │
│   ├── utilities/          # Helper classes and constants
│   │   ├── navigation.dart                    # Route management using GetX
│   │   ├── theme_colors.dart                  # Color definitions & palettes
│   │   ├── strings.dart                       # Text constants
│   │   ├── scale.dart                        # Responsive scaling utilities
│   │   ├── assets.dart                       # Asset path management
│   │   └── widgets/                          # Shared widgets
│   │       ├── icon_from_image.dart          # Custom icon widget
│   │       └── chip_list_horizontal.dart     # Reusable chip list
│   │
│   └── view/              # UI components organized by feature
│       ├── campaign/      # Campaign feature UI components
│       │   ├── campaign.dart                 # Main campaign screen
│       │   ├── campaign_tab.dart             # Tab navigation widget
│       │   └── campaign_detail_card.dart     # Campaign item widget
│       │
│       ├── homepage/      # Home feature components
│       │   ├── home_page.dart               # Main home screen
│       │   └── home_page_header.dart        # Custom header widget
│       │
│       ├── splash/       # Splash screen components
│       │   └── splash_screen.dart           # Initial loading screen
│       │
│       └── my_information/       # My Information Screen components
│           ├── basic_information/            # Basic Information Screen components
│           └── set_password/                 # Set Password Screen components
```

### Key Components Explanation

1. **Controllers/**
   - Implements GetX pattern for state management
   - Separates business logic from UI
   - Handles data flow and state updates
   - Manages lifecycle events

2. **Models/**
   - Pure Dart classes for data representation
   - Implements JSON serialization
   - Handles data validation
   - Provides type safety

3. **Services/**
   - Singleton services for app-wide functionality
   - Handles platform-specific implementations
   - Manages global state and configurations
   - Implements business logic

4. **Utilities/**
   - Contains reusable helper functions
   - Manages constants and configurations
   - Provides shared widgets
   - Handles responsive scaling

5. **Repositories/**
   - Feature-first organization
   - Implements UI components
   - Uses GetX for state binding
   - Maintains separation of concerns

### Design Patterns

- **MVVM**: Separation of UI and business logic
- **Repository Pattern**: Data access abstraction
- **Singleton**: For service classes
- **Factory**: For creating model instances
- **Observer**: Through GetX reactive programming

## Implementation Details

### State Management
- GetX for reactive state management
- Centralized state controllers
- Memory-efficient widget rebuilds
- Dependency injection pattern

### Campaign Feature
- Mock API integration with typed responses

### Native Integration
#### Android (Kotlin)
```kotlin
- Custom MethodChannel implementation
- Runtime permission handling
```

#### iOS (Swift)
```swift
- Custom MethodChannel implementation
- AVFoundation permission handling
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.5          # State management 
```

## Development Timeline (Total: 8 Hours)

### Day 1 :
- Project setup & architecture 
- Basic UI implementation 
- Theme service implementation 
- Navigation setup 

### Day 2 :
- Campaign feature implementation 
- Native permission integration 
- Testing & bug fixes 
- Documentation 

## Technical Decisions & Trade-offs

### Architecture
- **Pattern**: Clean Architecture with MVVM
- **State Management**: GetX over Provider/Bloc for simplicity
- **Folder Structure**: Feature-first organization
- **Code Generation**: Minimal use to reduce build complexity

### Performance Optimizations
- Custom widget scaling without external packages
- Lazy loading of campaign data

### Native Integration
- Custom method channels over packages for:
  - Better control over native implementations
  - Reduced dependency overhead
  - Platform-specific optimizations





