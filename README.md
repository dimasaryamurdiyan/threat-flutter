# Security Alert Companion App

A simplified Security Alert Companion App built with Flutter.

## Features

- ✅ View a list of security alerts
- ✅ View detailed alert information (threat type, severity, timestamp, source)
- ✅ Acknowledge or dismiss alerts
- ✅ Local data persistence with offline support
- ✅ Search and filter alerts by severity or threat type

## Architecture

This app follows **Clean Architecture** principles with:

- **Data Layer** - Hive local storage + HTTP API integration
- **Domain Layer** - Business logic and use cases
- **Presentation Layer** - Riverpod state management + Flutter UI

### Key Technologies

- **Flutter** - UI framework
- **Riverpod** - State management
- **Hive** - Local database for offline storage
- **Clean Architecture** - Separation of concerns

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / Xcode for device testing

### Installation

1. Install dependencies
```bash
flutter pub get
```

2. Generate Hive adapters
```bash
flutter packages pub run build_runner build
```

3. Run the app
```bash
flutter run
```

## Project Structure

```
lib/
├── core/                    # App initialization & constants
├── data/                    # Data layer (repositories, models, datasources)
├── domain/                  # Domain layer (entities, use cases)
└── presentation/            # UI layer (screens, components, providers)
    ├── components/          # Reusable UI components
    ├── providers/           # Riverpod state management
    └── screen/             # Main screens
```