# Garage Finder Application

A premium Flutter application for finding and booking parking spots in Addis Ababa (AASTU, Tuludimtu area). Built with a modern dark/teal aesthetic and real-time Firebase integration.

## 🚀 Features

- **Real-time Map Integration**: Discover parking spots near your current location using OpenStreetMap.
- **Advanced Search**: Search for parking spots by name or specific services (CCTV, EV Charging, etc.).
- **Smart Filtering**: Filter spots based on availability, rating, and distance.
- **Booking System**: Reserve parking spots for specific durations with automatic price calculation.
- **Favorites**: Save your preferred parking spots for quick access.
- **Reservation Management**: View active, completed, and cancelled bookings with detailed status tracking.
- **Premium UI**: Modern dark theme with smooth animations and responsive layouts.

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **Database**: [Firebase Cloud Firestore](https://firebase.google.com/docs/firestore)
- **Authentication**: [Firebase Auth](https://firebase.google.com/docs/auth)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Maps**: [flutter_map](https://pub.dev/packages/flutter_map)
- **Location**: [Geolocator](https://pub.dev/packages/geolocator)
- **Styling**: [Google Fonts (Outfit & Inter)](https://pub.dev/packages/google_fonts)

## 📦 Project Structure

```
lib/
├── core/           # Core constants, themes, and absolute paths
├── models/         # Data models (Parking, Reservation, AppUser)
├── providers/      # State management (Auth, Parking, Location)
├── screens/        # UI Screens (Home, Search, Bookings, Auth)
├── services/       # External services (Firestore, Auth, Location)
└── widgets/        # Reusable UI components
```

## 🚦 Getting Started

### Prerequisites

- Flutter SDK (Latest Version)
- Firebase Account
- Android Studio / VS Code

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/BaslielMesfin/Garage-Finder-Application.git
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Setup Firebase:
   - Create a new Firebase project.
   - Add Android/iOS apps to the project.
   - Download and place `google-services.json` / `GoogleService-Info.plist` in the respective directories.

4. Run the app:
   ```bash
   flutter run
   ```

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.
