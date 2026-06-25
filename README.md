# ScanCargo — Barcode + OCR Scanner

A logistics mobile application for scanning barcodes/QR codes, capturing package labels, and extracting text via OCR.

## Requirements

- Flutter 3.22+
- Dart 3.0+
- Android SDK 21+ / iOS 15.5+
- Physical device or emulator with camera

## Setup & Run

```bash
# Install dependencies
flutter pub get

# Run on connected device
flutter run

# Build Android APK
flutter build apk --release

# Build iOS (requires macOS + Xcode)
flutter build ios --release
```

## Permissions

**Android** — Camera permission is requested at runtime when the scanner opens.

**iOS** — Camera usage description is pre-configured in `Info.plist`.

## Architecture

```
lib/
├── app/            # App entry, theme, GoRouter
├── core/           # DI (get_it), Result type, shared widgets, utils
└── features/
    ├── splash/     # Animated branded splash
    ├── home/       # Dashboard with stats + recent scans
    ├── scanner/    # Barcode/QR scanning — domain + data + BLoC
    ├── ocr/        # ML Kit OCR — domain + data + BLoC
    └── history/    # Full scan history + detail view
```

**State management**: BLoC / Cubit (`flutter_bloc`)
**Navigation**: GoRouter
**Local storage**: Hive
**Barcode scanning**: mobile_scanner (ML Kit on Android, AVFoundation on iOS)
**OCR**: google_mlkit_text_recognition (on-device, supports Cyrillic + Latin)
**DI**: get_it

## User Flow

```
Splash → Home
Home   → [Scan Package] → Scanner
Scanner → barcode detected + image captured → OCR Processing
OCR Processing → text extracted + saved → Scan Detail
Home / History → Scan Detail (tap any record)
```
