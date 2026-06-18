# huroofi
### Educational app for children with dyslexia

---

## Architecture

**3-Layer Clean Architecture:**
```
Presentation → Domain ← Data
```

| Layer | Responsibility |
|-------|---------------|
| **Presentation** | UI screens & widgets |
| **Domain** | Business logic, entities, use cases (pure Dart) |
| **Data** | API calls, Firebase, local storage |

---

## Project Structure

```
lib/
├── core/
│   ├── constants/       # App, API, Asset constants
│   ├── di/              # Dependency injection (get_it + injectable)
│   ├── errors/          # Failures & exceptions
│   ├── extensions/      # Context, String, Num extensions
│   ├── network/         # Dio client, API client, network info
│   ├── router/          # GoRouter routes
│   ├── theme/           # Colors, text styles, app theme
│   ├── usecase/         # Base use case classes
│   ├── utils/           # Audio service, logger, validators
│   └── widgets/         # Shared widgets
│
└── features/
    ├── auth/
    ├── child_profile/

```

Each feature follows this structure:
```
feature/
├── data/
│   ├── datasources/     # Remote (API/Firebase) & Local (cache)
│   ├── models/          # JSON serializable models
│   └── repositories/    # Repository implementations
├── domain/
│   ├── entities/        # Pure Dart classes (no Flutter dependency)
│   ├── repositories/    # Abstract interfaces
│   └── usecases/        # Single responsibility business logic
└── presentation/
    ├── screens/         # Full screens
    └── widgets/         # Feature-specific widgets
```

---

## State Management: BLoC

Every BLoC has:
- `*_event.dart` — what can happen
- `*_state.dart` — what the UI shows
- `*_bloc.dart` — business logic

---

## Getting Started

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate code (JSON models + DI)
flutter pub run build_runner build --delete-conflicting-outputs

# 3. Setup Firebase
# Add google-services.json to android/app/
# Add GoogleService-Info.plist to ios/Runner/

# 4. Run
flutter run
```

---
