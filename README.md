# 📷 Image Gallery

A beautiful and responsive Flutter image gallery application with smooth Hero animations, interactive image viewing, and dark mode support.

## ✨ Features

- **Grid Gallery View**: Browse images in an elegant 2-column grid layout
- **Hero Animations**: Smooth transitions when opening images
- **Interactive Image Viewer**: Pinch to zoom and pan images
- **Dark Mode Support**: Toggle between light and dark themes
- **Material Design 3**: Modern UI with Material 3 components
- **Responsive Design**: Adapts beautifully to different screen sizes

## 📱 Screenshots

<div align="center">
  <img src="assets/screenshots/light_mode.png" width="250" alt="Gallery Light Mode"/>
  <img src="assets/screenshots/dark_mode.png" width="250" alt="Gallery Dark Mode"/>
  <img src="assets/screenshots/image_view.png" width="250" alt="Image Viewer"/>
</div>

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point and configuration
├── screens/
│   ├── gallery_screen.dart   # Main gallery grid view
│   └── image_view_screen.dart # Full-screen image viewer
├── widgets/
│   └── image_tile.dart       # Reusable image tile component
└── theme/
    └── theme_provider.dart   # Theme management with Provider

assets/
├── images/                   # Gallery images
│   ├── dog.jpg
│   ├── mountain.jpg
│   ├── house.jpg
│   ├── space.jpg
│   ├── sydney.jpg
│   └── umberalla.jpg
└── screenshots/              # App screenshots
    ├── light_mode.png
    ├── dark_mode.png
    └── image_view.png
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/AhmedYousef72/image_gallery.git
   cd image_gallery
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Verify assets structure**
   
   Make sure your assets folder contains:
   ```
   assets/
   ├── images/
   │   └── (your gallery images)
   └── screenshots/
       ├── light_mode.png
       ├── dark_mode.png
       └── image_view.png
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
```

Add to your `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/images/
    - assets/screenshots/
```

## 🎨 Features Breakdown

### Gallery Screen
- Displays images in a responsive grid layout
- Theme toggle button in the app bar
- Smooth scrolling with bouncing physics
- Tap any image to view full screen

### Image View Screen
- Full-screen image display with black background
- Interactive zoom and pan capabilities
- Hero animation transition from gallery
- Back navigation with transparent app bar

### Theme Management
- Light and dark mode support
- Persistent theme selection using Provider
- Material 3 design system
- Blue color scheme seed

## 🛠️ Built With

- [Flutter](https://flutter.dev/) - UI framework
- [Provider](https://pub.dev/packages/provider) - State management
- [Material Design 3](https://m3.material.io/) - Design system

## 📝 Usage

### Adding New Images

1. Add your image files to `assets/images/`
2. Update the `imageNames` list in `gallery_screen.dart`:

```dart
final List<String> imageNames = const [
  "dog.jpg",
  "mountain.jpg",
  "your_new_image.jpg", // Add here
];
```

### Customizing the Grid

Modify the `GridView.builder` parameters in `gallery_screen.dart`:

```dart
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,        // Number of columns
  mainAxisSpacing: 12,      // Vertical spacing
  crossAxisSpacing: 12,     // Horizontal spacing
  childAspectRatio: 0.85,   // Tile aspect ratio
),
```

## 👤 Author

**Ahmed Yousef**

- GitHub: [@AhmedYousef72](https://github.com/AhmedYousef72)
