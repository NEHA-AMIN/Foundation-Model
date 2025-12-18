# FoundationModel-neha

An iOS/macOS application that leverages Apple's Foundation Models to generate intelligent travel itineraries for various landmarks around the world. The app uses AI-powered language models to create personalized trip plans based on user preferences and selected destinations.

## 📋 Overview

FoundationModel-neha is a SwiftUI-based travel planning application that combines stunning landmark imagery with AI-powered itinerary generation. Users can explore different landmarks and have custom travel plans generated for them with activities, hotel recommendations, and restaurant suggestions.

## ✨ Features

- **Landmark Explorer**: Browse through a curated collection of beautiful landmarks from around the world
- **AI-Powered Itinerary Generation**: Uses Apple's Foundation Models to create intelligent, personalized travel plans
- **Multiple Trip Modes**:
  - **Kid Mode**: Family-friendly activities, playgrounds, museums with kids programs
  - **Adventure Mode**: Outdoor activities, high-adventure experiences, challenging trails
- **Smart Recommendations**: AI-driven suggestions for:
  - Activities and points of interest
  - Hotels with ratings and location data
  - Restaurants tailored to your trip style
- **Interactive Maps**: View landmarks and suggested locations on integrated maps
- **Cross-Platform**: Supports both iOS and macOS

## 🛠 Technologies

- **SwiftUI**: Modern declarative UI framework
- **Foundation Models**: Apple's AI/ML framework for language model integration
- **MapKit**: For location and mapping features
- **Core Location**: Geographic coordinate handling
- **Google Places API**: For finding real points of interest
- **Swift Observation**: Modern state management with @Observable

## 📁 Project Structure

```
FoundationModel-neha/
├── App/
│   └── FoundationModelsCodeAlongApp.swift    # Main app entry point
├── Models/
│   ├── Landmark.swift                         # Landmark data model
│   ├── Itinerary.swift                        # Trip itinerary structure
│   ├── HotelSuggestion.swift                  # Hotel recommendation model
│   ├── ModelData.swift                        # Data management
│   └── GooglePlacesService.swift              # Google Places integration
├── ViewModels/
│   ├── ItineraryGenerator.swift               # AI itinerary generation logic
│   └── FindPointsOfInterestTool.swift         # POI discovery tool
├── Views/
│   ├── LandmarksHomeView.swift                # Main landmark browser
│   ├── 1-LandmarkDetailView.swift             # Landmark details
│   ├── 2-LandmarkTripView.swift               # Trip planning view
│   ├── 3-ItineraryView.swift                  # Generated itinerary display
│   └── Components/                            # Reusable UI components
├── Resources/
│   ├── landmarkData.json                      # Landmark database
│   └── Assets.xcassets/                       # Images and assets
├── Utilities/
│   ├── LocationLookup.swift                   # Location utilities
│   └── Utils.swift                            # Helper functions
└── Playgrounds/
    └── Playground.swift                       # Development playground
```

## 🚀 Getting Started

### Prerequisites

- macOS 14.0+ or iOS 17.0+
- Xcode 15.0+
- Swift 5.9+
- Apple Foundation Models framework
- Google Places API key (for production use)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd foundation-model-neha
```

2. Open the project in Xcode:
```bash
open FoundationModel-neha/FoundationModel-neha.xcodeproj
```

3. Configure your API keys:
   - Add your Google Places API key in the configuration file
   - Update `SampleCode.xcconfig` with necessary credentials

4. Build and run the project in Xcode

## 💡 How It Works

1. **Browse Landmarks**: Start by selecting a landmark from the home screen
2. **Choose Your Mode**: Select between Kid Mode or Adventure Mode
3. **Generate Itinerary**: The app uses AI to create a custom itinerary including:
   - Daily activities
   - Hotel recommendations
   - Restaurant suggestions
4. **View & Explore**: Review your generated itinerary with interactive maps and details

### AI Integration

The app uses Apple's Foundation Models framework with:
- **Language Model Sessions**: For conversational AI interactions
- **Tool Calling**: The AI can invoke the `FindPointsOfInterestTool` to search for real businesses
- **Structured Generation**: Creates itineraries in a structured, predictable format
- **Context-Aware**: Adapts recommendations based on selected mode (kid-friendly vs adventure)

## 🎨 Features in Detail

### Trip Modes

**Kid Mode**
- Family-friendly activities prioritized
- Age-appropriate venues
- Playgrounds and children's museums
- Kid-suitable restaurants and hotels

**Adventure Mode**
- Outdoor and high-activity experiences
- Hiking, water sports, challenging trails
- Adrenaline-focused activities
- Adult-oriented recommendations

### Smart Recommendations

The AI model considers:
- Landmark location and characteristics
- User-selected trip mode
- Local points of interest
- Ratings and reviews
- Geographic proximity

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

See the `LICENSE.txt` file for licensing information.

## 🔧 Configuration

The project uses `.xcconfig` files for configuration management. Key configuration:
- `SampleCode.xcconfig`: Contains project-wide build settings

## 📱 Platform Support

- **iOS**: 17.0+
- **macOS**: 14.0+ (with optimized 500x800 window size)

## 🙏 Acknowledgments

- Apple Foundation Models team for the AI framework
- Google Places API for location data
- SwiftUI community for inspiration

---

**Note**: This is a sample/educational project demonstrating the integration of Apple's Foundation Models framework with a real-world travel planning application.
