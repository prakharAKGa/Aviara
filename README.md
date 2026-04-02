# Aviara Labs - User Directory App

A production-grade Flutter application demonstrating Clean Architecture, BLoC state management, and the Controller pattern.

## Why Clean Architecture & BLoC?

Choosing **Clean Architecture** and **BLoC** ensures the application is scalable, maintainable, and testable:

### 1. Separation of Concerns (Clean Architecture)
- **Decoupling**: Business logic (Domain) is independent of the UI (Presentation) and data sources (Data). This makes it easy to swap out a database or API without touching the UI.
- **Maintainability**: New developers can easily navigate the project as each layer has a specific responsibility.
- **Testability**: Pure logic in use cases and entities can be tested without Flutter dependencies.

### 2. Predictable State Management (BLoC)
- **Explicit Transitions**: Using BLoC ensures every state change is triggered by an event, making the data flow predictable and easy to debug.
- **Improved UX**: Handling loading, success, error, and empty states explicitly leads to a more robust and professional user experience.
- **Reactive Programming**: It allows for efficient reactive UI updates without manual state synchronization.

## Architecture & Design Patterns

### 1. Clean Architecture
The project is strictly divided into three layers:
- **Data**: Handlers for API (Remote) and Caching (Local).
- **Domain**: Pure business logic, entities, and use cases.
- **Presentation**: UI widgets, BLoCs, and Controllers.

### 2. State Management (BLoC)
Uses the **class-per-state** pattern for predictable and type-safe state transitions (`UserLoading`, `UserLoaded`, `UserError`, etc.).

### 3. Controller Pattern
UI logic (scrolling, search triggering, etc.) is separated into a dedicated `UserListController` to keep widgets clean and focused on layout.

### 4. Dependency Injection
Powered by `GetIt` (Service Locator) for decoupling and testability.

## Key Features
- **Infinite Scrolling**: Batched loading (6 items per page).
- **Search with Debouncing**: 300ms delay for performance.
- **Offline Mode**: Automatic caching using SharedPreferences.
- **Premium Dark Theme**: State-of-the-art UI with shimmer effects.

## Getting Started
1. Run `flutter pub get`
2. Run `flutter run`
