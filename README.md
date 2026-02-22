# Base Flutter

Flutter base project with **Clean Architecture**.

![img.png](img.png)

## Architecture

```
lib/
├── app.dart                          # Root MaterialApp
├── main.dart                         # Entry point
├── core/
│   ├── config/                       # Environment configs
│   ├── constants/                    # App constants, API endpoints, storage keys
│   ├── di/                           # Dependency injection (GetIt)
│   ├── error/                        # Failure classes
│   ├── extensions/                   # Dart extensions
│   ├── network/                      # Dio client, API exception
│   ├── observers/                    # BlocObserver
│   ├── router/                       # GoRouter config
│   ├── theme/                        # Colors, typography, spacing, theme
│   ├── usecase/                      # Base UseCase
│   └── utils/                        # Utility functions
├── features/
│   └── <feature>/
│       ├── data/
│       │   ├── datasources/          # Remote & local data sources
│       │   ├── models/               # Data models (JSON serializable)
│       │   └── repositories/         # Repository implementations
│       ├── domain/
│       │   ├── entities/             # Business entities
│       │   ├── repositories/         # Repository contracts
│       │   └── usecases/             # Use cases
│       └── presentation/
│           ├── bloc/                 # BLoC / Cubit
│           ├── pages/                # Screen widgets
│           └── widgets/              # Feature-specific widgets
├── shared/
│   └── widgets/                      # Common reusable widgets
└── assets/
    ├── fonts/
    ├── icons/
    └── images/
```

## Tech Stack

| Category            | Package                |
|---------------------|------------------------|
| State Management    | flutter_bloc           |
| DI                  | get_it                 |
| Networking          | dio                    |
| Routing             | go_router              |
| Storage             | shared_preferences, flutter_secure_storage |
| Code Generation     | freezed, json_serializable |

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run code generation
dart run build_runner build --delete-conflicting-outputs

# Run app
flutter run
```

## Environment

- **Dev**: `flutter run --dart-define=ENV=dev`
- **Staging**: `flutter run --dart-define=ENV=staging`
- **Production**: `flutter run --dart-define=ENV=prod`


---

## 📄 License

[MIT license](https://github.com/1206dev/Flutter-Clean-Architecture-Base-Project-Bloc-Dio-GoRouter-GetIt-/blob/master/LICENSE) © 2026 1206dev

