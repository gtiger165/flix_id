# Authentication Module

This directory contains the authentication feature module following Clean Architecture principles with feature-based Separation of Concerns (SOC).

## Architecture Overview

The authentication module is structured following Clean Architecture principles:

```
authentication/
├── data/                   # Data Layer
│   ├── datasources/        # Data sources (Remote API, Local DB, etc.)
│   ├── models/             # Data models with JSON serialization
│   └── repositories/       # Repository implementations
├── domain/                 # Domain Layer (Business Logic)
│   ├── entities/           # Business entities (pure Dart classes)
│   ├── repositories/       # Repository interfaces/contracts
│   └── usecases/           # Business use cases
└── presentation/           # Presentation Layer (UI)
    ├── pages/              # Screen/Page widgets
    ├── providers/          # State management (Provider, Riverpod, etc.)
    └── widgets/            # Reusable UI components
```

## Layer Responsibilities

### Data Layer (`data/`)

- **Datasources**: Handle data retrieval from various sources (APIs, databases, cache)
  - Remote datasources: API calls, network requests
  - Local datasources: Local database, shared preferences, secure storage
- **Models**: Data transfer objects with serialization/deserialization logic
- **Repositories**: Concrete implementations of domain repository interfaces

### Domain Layer (`domain/`)

- **Entities**: Core business objects representing the authentication domain
- **Repositories**: Abstract interfaces defining data access contracts
- **Use Cases**: Business logic and application-specific rules
  - Login, Register, Logout
  - Password reset, Email verification
  - Session management, Token refresh

### Presentation Layer (`presentation/`)

- **Pages**: Full screen widgets representing app screens
- **Providers**: State management for authentication-related data
- **Widgets**: Reusable UI components specific to authentication

## Benefits of Feature-Based SOC

1. **Modularity**: Each feature is self-contained and can be developed independently
2. **Maintainability**: Changes to authentication logic are isolated to this module
3. **Testability**: Each layer can be tested in isolation
4. **Scalability**: Easy to add new authentication features without affecting other modules
5. **Team Collaboration**: Multiple developers can work on different layers simultaneously

## Usage

Import the authentication module in your app:

```dart
import 'package:flix_id/authentication/authentication.dart';
```

This gives you access to all authentication-related components through clean barrel exports.

## Migration Strategy

To migrate existing authentication code to this structure:

1. Move existing auth models to `data/models/`
2. Move API calls to `data/datasources/`
3. Create repository implementations in `data/repositories/`
4. Extract business logic into use cases in `domain/usecases/`
5. Move UI components to appropriate `presentation/` folders
6. Update imports to use the new barrel exports

## Dependencies Flow

```
presentation/ → domain/ → data/
```

- Presentation depends on Domain (use cases, entities)
- Data implements Domain contracts (repository interfaces)
- Domain is independent (pure business logic)
