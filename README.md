# flutter_bloc_setup

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


lib/
├── core/                       # Shared logic across the app
│   ├── error/                  # Custom Exceptions/Failures
│   ├── network/                # API Clients (Dio/Http wrappers)
│   └── widgets/                # Reusable generic widgets (Buttons, Loaders)
├── config/                     # App Configuration
│   ├── routes/                 # GoRouter configuration
│   └── theme/                  # App Theme data
├── di/                         # Dependency Injection
│   └── app_binding.dart        # Service Locator setup
├── features/                   # Feature-First Modules
│   └── posts/                  # The "Posts" Feature
│       ├── data/               # Data Layer (Raw Data)
│       │   ├── models/         # JSON parsing classes
│       │   ├── datasources/    # API calls (Http/Dio)
│       │   └── repositories/   # Implementation of Domain Repositories
│       ├── domain/             # Domain Layer (Business Rules - Pure Dart)
│       │   ├── entities/       # Core business objects
│       │   └── repositories/   # Abstract Interfaces
│       └── presentation/       # UI Layer
│           ├── bloc/           # Bloc, Events, States
│           ├── pages/          # Screens (Scaffolds)
│           └── widgets/        # Feature-specific widgets
└── main.dart                   # Entry point


Why this is "Robust" and "Senior Level":

1. Separation of Concerns: The UI doesn't know about HTTP. The Bloc doesn't know about JSON. The Repository doesn't know about the UI.
2. Testability: Because we use Dependency Injection (sl), we can easily mock the Repository when testing the Bloc, or mock the HTTP client when testing the Data Source.
3. Scalability: If you need to add a "Comments" feature, you simply create lib/features/comments and repeat the structure. The posts folder remains untouched.
4. BlocConsumer: We used BlocConsumer to handle UI building and Error SnackBar logic in one place, which is cleaner than nesting a Listener inside a Builder.

features/posts/domain/entities/post_entity.dart
                    |
                   \|/
features/posts/domain/repositories/post_repository.dart
                    |
                   \|/
features/posts/data/models/post_model.dart
                    |
                    |
features/posts/data/datasources/post_remote_data_source.dart
                    |
                    |
features/posts/data/repositories/post_repository_impl.dart
                    |
                    |
features/posts/presentation/bloc/post_event.dart
                    |
                    |
features/posts/presentation/bloc/post_state.dart
                    |
                    |
features/posts/presentation/bloc/post_bloc.dart
                    |
                    |
    di/app_binding.dart
                    |
                    |
config/routes/app_router.dart
                    |
                    |
features/posts/presentation/pages/posts_page.dart
