# Mini Bucket - Clean Architecture Flutter App

A beautifully crafted Flutter application featuring three productivity tools: Bucket List, Gratitude Jar, and Decision Wheel. Built with Clean Architecture principles, Cubit state management, and optimized for both iOS and Android with smooth animations and responsive UI.

## 🌟 Features

### 📝 Bucket List
- Add and manage life goals
- Check off completed tasks
- Delete finished items
- Persistent storage

### 💖 Gratitude Jar
- **Animated 3D Jar** with realistic physics
- Add gratitude notes
- Shake animation on tap
- Particle effects when adding notes
- Fill level indicator
- View all notes in bottom sheet
- Empty jar functionality

### 🎯 Decision Wheel
- Add multiple options
- Animated fortune wheel
- Smooth spinning physics
- Random selection
- Clear all options

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/
│   ├── constants/      # App-wide constants
│   ├── theme/          # Theme configuration
│   └── utils/          # Utility functions (responsive, platform)
├── features/
│   ├── [feature]/
│   │   ├── data/
│   │   │   ├── datasources/    # Local data sources
│   │   │   ├── models/         # Data models
│   │   │   └── repositories/   # Repository implementations
│   │   ├── domain/
│   │   │   ├── entities/       # Business entities
│   │   │   ├── repositories/   # Repository interfaces
│   │   │   └── usecases/       # Business logic
│   │   └── presentation/
│   │       ├── cubit/          # State management
│   │       ├── pages/          # UI screens
│   │       └── widgets/        # Reusable widgets
├── injection_container.dart    # Dependency injection
└── main.dart                   # Entry point
```

### Architecture Layers

1. **Presentation Layer**
   - UI components (Pages, Widgets)
   - State management (Cubit)
   - User interaction handling

2. **Domain Layer**
   - Business entities
   - Repository contracts
   - Use cases (business logic)

3. **Data Layer**
   - Data sources (Hive local storage)
   - Models (data representations)
   - Repository implementations

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd mini_bucket_clean_arch
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📦 Dependencies

### State Management
- **flutter_bloc** (^8.1.3) - BLoC/Cubit state management
- **equatable** (^2.0.5) - Value equality

### Data Persistence
- **hive** (^2.2.3) - Fast, lightweight NoSQL database
- **hive_flutter** (^1.1.0) - Hive integration for Flutter

### Dependency Injection
- **get_it** (^7.6.4) - Service locator

### UI Components
- **flutter_fortune_wheel** (^1.3.1) - Animated fortune wheel

## 🎨 Design Highlights

### Responsive Design
- Adaptive layouts for mobile, tablet, and desktop
- Responsive font sizes and spacing
- Platform-specific scroll physics

### Animations
1. **Gratitude Jar**
   - Shake animation with elastic curve
   - Fill level animation
   - Particle effects (floating hearts)
   - Physics-based interactions

2. **Wheel**
   - Smooth spinning with deceleration
   - 3-second spin duration
   - Platform-specific haptic feedback

3. **General**
   - Page transitions
   - Card elevation effects
   - Smooth state transitions

### Performance Optimizations
- **ListView caching**: 500px cache extent
- **Lazy loading**: Only render visible items
- **Const constructors**: Reduce rebuilds
- **IndexedStack**: Keep page state when switching tabs
- **Efficient state management**: Cubit for predictable updates

## 🔧 Configuration

### Theme Customization
Edit `lib/core/theme/app_theme.dart` to customize colors, fonts, and styles.

### Constants
Modify `lib/core/constants/app_constants.dart` for:
- Animation durations
- Jar properties
- Responsive breakpoints
- Storage configurations

## 📱 Platform-Specific Features

### iOS
- Bouncing scroll physics
- Cupertino page transitions
- iOS-style haptic feedback
- Safe area handling

### Android
- Clamping scroll physics
- Material page transitions
- Android-style haptic feedback
- System UI customization

## 🧪 Testing

Run tests with:
```bash
flutter test
```

## 🔨 Building

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 📝 Code Quality

- **Clean Architecture**: Separation of concerns
- **SOLID Principles**: Maintainable and scalable code
- **Dependency Injection**: Loose coupling
- **Type Safety**: Strong typing throughout
- **Immutability**: Using Equatable for state

## 🎯 Future Enhancements

- [ ] Add unit tests
- [ ] Add integration tests
- [ ] Implement dark mode
- [ ] Add cloud sync
- [ ] Export/import data
- [ ] Custom themes
- [ ] Animations customization
- [ ] Widget tests

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Development

### Adding a New Feature

1. Create feature folder structure in `lib/features/`
2. Define entities in `domain/entities/`
3. Create repository interface in `domain/repositories/`
4. Implement use cases in `domain/usecases/`
5. Create models in `data/models/`
6. Implement data source in `data/datasources/`
7. Implement repository in `data/repositories/`
8. Create Cubit and states in `presentation/cubit/`
9. Build UI in `presentation/pages/`
10. Register dependencies in `injection_container.dart`

### Code Style
- Follow Flutter style guide
- Use meaningful variable names
- Add comments for complex logic
- Keep functions small and focused
- Use const constructors where possible

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📧 Contact

For questions or suggestions, please open an issue.

---

Made with ❤️ using Flutter and Clean Architecture