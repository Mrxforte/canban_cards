# Kanban Cards

A production-ready Flutter application for managing tasks in a Kanban board style, similar to Trello.

## Features

- **MVVM Architecture**: Clean separation of concerns with Model-View-ViewModel pattern.
- **State Management**: Provider for efficient state management.
- **Dependency Injection**: GetIt for managing dependencies.
- **Navigation**: Go Router for declarative routing.
- **Clean Architecture**: Organized into presentation, domain, and data layers.
- **Repository Pattern**: Abstraction over data sources.
- **DTO + Model Mapping**: Data transfer objects with entity mapping.
- **Caching**: Local storage with SharedPreferences for offline support.
- **Drag & Drop**: Smooth task movement between columns and reordering.
- **Optimistic Updates**: Immediate UI feedback with rollback on failure.
- **Theming**: Light and dark themes with preference storage.
- **Responsive Design**: Adaptive layout optimized for portrait orientation.
- **Error Handling**: Global error handling with user-friendly messages.
- **Code Quality**: Null safety, linting, and reusable widgets.

## Architecture Overview

### Layers

- **Presentation Layer**: Pages, widgets, viewmodels, and providers.
- **Domain Layer**: Entities, repositories (interfaces), and use cases.
- **Data Layer**: Models, DTOs, repositories (implementations), and data sources.

### Key Components

- **Authentication**: Bearer token stored in memory.
- **API Integration**: Fetch tasks from KPI Drive API and save changes.
- **Kanban Board**: Columns represent parent_id, tasks sorted by order.
- **Drag & Drop**: Move tasks between columns (update parent_id) or reorder within column (update order).

## Getting Started

1. Clone the repository.
2. Run `flutter pub get` to install dependencies.
3. Run `flutter run` to start the application.

## API Endpoints

- **Fetch Tasks**: `POST /indicators/get_mo_indicators`
- **Save Changes**: `POST /indicators/save_indicator_instance_field`

## Testing

Run tests with `flutter test`.

## Screenshots

[Add screenshots here]

## Contributing

[Add contribution guidelines]

## License

[Add license information]
