# 🚌 SahYatri - Live Bus Occupancy App

**SahYatri** is a real-time Flutter application that displays **live bus occupancy** data with advanced UX enhancements. It helps commuters plan their rides by visualizing how full each bus is, using an intuitive animated UI, granular color codes, and human-friendly timestamps.

---

## 📱 Features

### Core Features
- 🔄 **Live Data Fetching**: Retrieves bus occupancy data from REST API with seamless integration
- 📊 **Visual Occupancy Indicators**: Animated color-coded progress bars show bus capacity at a glance
- 🌗 **Dark/Light Mode**: Toggle between light and dark themes for comfortable viewing anytime
- 🔄 **Pull-to-Refresh**: Manual refresh capability with swipe gesture for instant data updates
- ⚡ **Auto-Refresh**: Automatically polls API every 5 seconds to keep information current

### UX Enhancements
- 🎨 **Granular Occupancy Color Coding**:
  - 🟢 **Green**: < 50% (Plenty of space)
  - 🟡 **Yellow**: 50–74% (Moderate occupancy)
  - 🟠 **Orange**: 75–99% (Getting full)
  - 🔴 **Red**: ≥ 100% (Full/Over capacity)
- 📊 **Percentage Display**: Shows both raw numbers and percentage (e.g., "45/60 (75%)")
- 🎯 **Progress Bar Overlay**: Percentage displayed directly on the animated progress bar with smart contrast
- ⏱️ **Relative Timestamps**: Human-readable time display ("2 minutes ago") using timeago package
- 🎬 **Smooth Animations**: 
  - 500ms animated progress bar transitions using TweenAnimationBuilder
  - Fade-in effects on data refresh for smooth visual updates
  - Proper animation controller lifecycle management
- 📍 **Detailed Bus Information**: 
  - Route numbers
  - Destinations
  - Current GPS locations
  - Camera/Bus ID display
- 🔽 **Dynamic Show More/Less**: Expandable list with smooth transitions
- 📱 **Responsive Design**: Works seamlessly across different screen sizes and orientations

---

## 📱 Screenshots

<p align="center">
  <img src="demo/screenshot1.jpeg" width="250" />
  <img src="demo/screenshot2.jpeg" width="250" />
  <img src="demo/screenshot3.jpeg" width="250" />
</p>

---

## 🏗️ Architecture

### Project Structure

```
lib/
├── main.dart                          # App entry point with theme management
├── models/
│   └── bus_occupancy.dart            # Enhanced data model with optional fields
├── screens/
│   └── occupancy_screen.dart         # Main screen with animation controller
├── services/
│   └── api_service.dart              # REST API integration service
└── widgets/
    └── occupancy_card.dart           # Enhanced card with animations & colors
```

### Data Flow

1. **API Service** fetches live data from the backend endpoint
2. **Automatic Sorting** by timestamp ensures most recent data appears first
3. **Animation Controller** manages smooth transitions on data updates
4. **Relative Time Formatting** converts UTC timestamps to user-friendly format
5. **Color Calculation** applies granular color coding based on occupancy percentage
6. **Animated Rendering** smoothly transitions progress bars during updates

---

## 🧱 Tech Stack

- **Framework**: Flutter (Dart)
- **HTTP Client**: http ^1.1.0 for REST API calls
- **State Management**: StatefulWidget with SingleTickerProviderStateMixin
- **UI Components**: Material Design widgets with custom enhancements
- **Animations**: 
  - AnimationController for fade transitions
  - TweenAnimationBuilder for progress bar animations
- **Time Formatting**: timeago ^3.3.0 for relative timestamps
- **Date Parsing**: intl ^0.18.1 for date/time operations
- **Data Parsing**: JSON serialization/deserialization

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (version ≥ 3.0.0)
- Dart SDK (version ≥ 3.0.0)
- Android Studio or VS Code with Flutter extensions
- Android/iOS device or emulator

### Installation

```bash
# Clone the repository
git clone https://github.com/AmanVerma1067/sahyatri_apk.git

# Navigate to project directory
cd sahyatri

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Dependencies

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
  intl: ^0.18.1
  timeago: ^3.3.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

---

## 🔧 Configuration

### API Endpoint

The app connects to the following API endpoint:
```dart
static const String apiUrl = "https://bus-api-ihcu.onrender.com/api/occupancy";
```

To use your own API:
1. Update the `apiUrl` in `lib/services/api_service.dart`
2. Ensure your API returns data in the following JSON format:

```json
[
  {
    "id": 1,
    "camera_id": "CAM-001",
    "occupancy": 45,
    "capacity": 60,
    "timestamp": "2025-10-02T10:30:00Z",
    "route_number": "5A",
    "destination": "Downtown Station",
    "location": "Main Street & 5th Ave"
  }
]
```

**Required Fields:**
- `id`: Unique identifier (integer)
- `camera_id`: Bus/Camera identifier (string)
- `occupancy`: Current passenger count (integer)
- `capacity`: Maximum bus capacity (integer)
- `timestamp`: ISO 8601 formatted UTC timestamp (string)

**Optional Fields:**
- `route_number`: Bus route designation (string)
- `destination`: Final stop name (string)
- `location`: Current GPS location description (string)

---

## 🎨 Features in Detail

### Granular Color Coding System

The app uses a sophisticated 4-tier color system that provides more nuanced occupancy feedback:

```dart
Color getOccupancyColor(double percent) {
  if (percent >= 1.0) return Colors.red;      // 100%+ Full
  if (percent >= 0.75) return Colors.orange;  // 75-99% Getting full
  if (percent >= 0.5) return Colors.yellow;   // 50-74% Moderate
  return Colors.green;                         // <50% Plenty of space
}
```

This provides users with better decision-making information compared to simple red/green indicators.

### Animated Progress Bars

Progress bars use `TweenAnimationBuilder` for smooth 500ms transitions:
- Eliminates jarring updates when occupancy changes
- Provides visual continuity during auto-refresh cycles
- Enhances perceived app responsiveness
- Color transitions animate smoothly with occupancy changes

### Percentage Display Logic

Occupancy percentages are calculated and displayed in two locations:
1. **Text Display**: "Occupancy: 45/60 (75%)"
2. **Progress Bar Overlay**: Centered percentage with smart contrast
   - White text on darker backgrounds (>50% occupancy)
   - Dark text on lighter backgrounds (<50% occupancy)
   - Shadow effects for improved readability

### Relative Time Implementation

Uses the `timeago` package for human-friendly timestamps:
- "just now" for updates within 15 seconds
- "2 minutes ago" for recent updates
- "3 hours ago" for older data
- Automatically converts UTC to local time zone
- Updates reflect the actual passage of time

### Auto-Refresh System

Intelligent polling mechanism:
- Polls API every 5 seconds using Timer.periodic
- Maintains smooth animations during updates
- Preserves user's show more/less state
- Properly cancels timer on widget disposal
- Includes mounted checks to prevent setState errors
- Optimized with ValueKey for efficient ListView updates

### Theme Support

Comprehensive theming system:
- Light and dark mode support
- Persistent theme toggle in app bar
- Smooth theme transitions without rebuilds
- Accessible color contrast in both modes
- Custom card colors adapt to theme
- Progress bar visibility optimized for each theme

### Enhanced Error Handling

Robust error management:
- Graceful API failure handling
- Loading states with descriptive messages
- Try-catch blocks around async operations
- Mounted checks before setState calls
- Console logging for debugging
- User-friendly error messages

---

## 🎯 Performance Optimizations

- **ValueKey Usage**: Efficient ListView updates with unique keys
- **Conditional Rendering**: Show More button only appears when needed
- **Animation Lifecycle**: Proper disposal of animation controllers
- **Timer Management**: Cancelled timers prevent memory leaks
- **Minimal Rebuilds**: Smart state management reduces unnecessary renders
- **Async Best Practices**: Mounted checks prevent post-disposal errors

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Development Guidelines

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Follow Flutter/Dart style guidelines
4. Write clear, descriptive commit messages
5. Test on both Android and iOS if possible
6. Update README.md if adding new features
7. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
8. Push to the branch (`git push origin feature/AmazingFeature`)
9. Open a Pull Request with detailed description

### Areas for Contribution

- Additional animation effects
- More detailed bus information displays
- Notification system for bus arrivals
- Map integration for bus locations
- Historical occupancy data visualization
- Accessibility improvements
- Localization/internationalization
- Unit and integration tests

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## 👨‍💻 Developer

**Aman Verma**

- GitHub: [@AmanVerma1067](https://github.com/AmanVerma1067)

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework and animation APIs
- Material Design for comprehensive UI/UX guidelines
- timeago package creators for elegant relative time formatting
- intl package for robust internationalization support
- Open source community for inspiration and best practices
- Contributors and testers who help improve the app

---

## 🔮 Future Enhancements

- Push notifications for bus arrival alerts
- Historical occupancy trends and analytics
- Favorite routes/buses functionality
- Real-time GPS tracking on map
- Predictive occupancy using ML
- Multi-language support
- Offline caching with local database
- Social features (bus reviews, ratings)

---

## 📞 Support

For issues, questions, or suggestions:
- Open an issue on [GitHub](https://github.com/AmanVerma1067/sahyatri_apk/issues)
- Contact the developer through GitHub
- Check existing issues before creating new ones

---

## 📊 Version History

### v2.0.0 (Current)
- ✨ Added 4-tier granular color coding system
- 📊 Implemented percentage display with overlay
- ⏱️ Added relative timestamp formatting
- 🎬 Enhanced with smooth progress bar animations
- 📍 Support for additional bus details (route, destination, location)
- 🎨 Improved visual hierarchy and information density
- 🔧 Better error handling and loading states

### v1.0.0
- 🚀 Initial release with basic occupancy display
- 🔄 API integration and auto-refresh
- 🌗 Dark/light theme support
- 📱 Pull-to-refresh functionality

---

<p align="center">Made with ❤️ using Flutter</p>
<p align="center">🚌 Helping commuters make informed travel decisions</p>