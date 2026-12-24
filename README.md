# Melvia

A premium Flutter Android application for discovering and preserving traditional musical instruments.

## Prerequisites
- Flutter SDK (stable, with Dart >= 3.3.0)
- Android Studio or VS Code with Flutter/Dart extensions
- Android SDK / emulator or a physical Android device

## Run
```bash
cd melvia
flutter pub get
flutter run
```

## Build release APK
```bash
cd melvia
flutter pub get
flutter build apk --release
```

The APK will be generated at:
`build/app/outputs/flutter-apk/app-release.apk`

## Notes
- Favorites are stored locally on device using SharedPreferences.
- Instrument images are loaded from the network (Unsplash) with caching and graceful fallbacks.
- The app uses Material 3 with a custom Melvia cultural heritage theme.

