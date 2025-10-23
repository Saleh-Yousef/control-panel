# Musaned Control Panel

A Flutter web application that serves as a control panel for managing mobile application settings, version control, and screen rollout management.

## Features

### 🚩 Feature Flags Management
- **View all feature flags** with their current status
- **Toggle feature flags** on/off to control app functionality
- **Add new feature flags** with name, description, and default state
- **Edit existing flags** to modify properties
- **Delete feature flags** when no longer needed
- **Real-time updates** using Riverpod state management

### 📱 App Version Control
- **Simple version management** with version number (integer) and force update flag
- **Direct API integration** ready for backend communication
- **Toggle force update** behavior for critical versions
- **Integrated into main dashboard** for quick access

### 🖥️ Screen Flags Management
- **Control screen rollout** for new refactored screens
- **Toggle between old and new screen versions**
- **Add new screen flags** with descriptions
- **Manage rollout strategy** for app redesigns
- **Real-time status updates**

### 🎨 Modern UI/UX
- **Material 3 design** with responsive layout
- **Unified dashboard** with all controls in one place
- **Clean navigation** using GoRouter
- **Form validation** for all inputs
- **Confirmation dialogs** for destructive actions

## Architecture

The application follows clean architecture principles:

- **Models**: Data classes for FeatureFlag, AppVersion, and ScreenFlag
- **Services**: State management using Riverpod StateNotifier
- **Screens**: UI components with integrated functionality
- **Routing**: Navigation using GoRouter

## Getting Started

### Prerequisites
- Flutter 3.8.1 or higher
- Dart SDK 3.8.1 or higher
- Chrome browser (for web development)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd musaned_control_pannel
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate code (for JSON serialization):
```bash
flutter packages pub run build_runner build
```

4. Run the application:
```bash
flutter run -d chrome --web-port 8081
```

The application will open in your default browser at `http://localhost:8081`.

## Usage

### Dashboard
The main dashboard provides integrated access to:
- **App Version Control**: Manage version number and force update settings
- **Screen Flags**: Control rollout of new refactored screens
- **Feature Flags**: Quick access to feature management

### App Version Control
1. **Set version number**: Enter the new version number (integer)
2. **Toggle force update**: Use the switch to enable/disable forced updates
3. **Update version**: Click "Update Version" to send changes to API
4. **API integration**: Ready for backend communication

### Screen Flags
1. **View screen status**: See which screens use old vs. new versions
2. **Toggle screens**: Switch between old and new screen implementations
3. **Add new screens**: Create new screen flags for rollout management
4. **Manage rollout**: Control the gradual rollout of refactored screens

### Feature Flags
1. **Navigate to management**: Use the "Manage Features" button
2. **View flags**: See all feature flags with their current status
3. **Toggle flags**: Use switches to enable/disable features
4. **Add flags**: Create new feature flags with descriptions

## Dependencies

- **flutter_riverpod**: State management
- **go_router**: Navigation and routing
- **json_annotation**: JSON serialization
- **shared_preferences**: Local storage (for future use)
- **dio**: HTTP client (for future API integration)

## Project Structure

```
lib/
├── main.dart                 # Application entry point
├── models/                   # Data models
│   ├── feature_flag.dart    # Feature flag model
│   ├── app_version.dart     # Simplified app version model
│   └── screen_flag.dart     # Screen rollout model
├── services/                 # Business logic
│   ├── feature_flag_service.dart
│   ├── app_version_service.dart
│   └── screen_flag_service.dart
└── screens/                  # UI screens
    ├── dashboard_screen.dart # Main dashboard with all controls
    └── feature_flags_screen.dart
```

## API Integration

The app version control is designed for easy API integration:

```dart
// Example API call in app_version_service.dart
Future<void> updateVersionAPI(int versionNumber, bool forceUpdate) async {
  // TODO: Implement API call to update version
  await dio.post('/api/version', data: {
    'versionNumber': versionNumber,
    'forceUpdate': forceUpdate,
  });
  
  // Update local state after successful API call
  updateVersion(versionNumber, forceUpdate);
}
```

## Future Enhancements

- **API Integration**: Connect to backend services
- **User Authentication**: Secure access control
- **Audit Logging**: Track all changes and actions
- **Real-time Updates**: WebSocket integration for live updates
- **Export/Import**: Data backup and restoration
- **Analytics**: Usage statistics and insights
- **Rollout Strategies**: Advanced rollout management

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and analysis
5. Submit a pull request

## License

This project is licensed under the MIT License.
