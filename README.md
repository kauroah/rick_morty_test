# Rick & Morty Characters – Flutter Test Task

A simple Flutter application that loads characters from the public
[Rick and Morty API](https://rickandmortyapi.com/), allows the user
to add them to favorites, and provides offline access to data.

## Features

- Characters list with:
  - Image, name, status, species, origin/location
  - Infinite scroll pagination
  - Star button to add/remove favorites
- Favorites screen:
  - Shows only favorite characters
  - Sort by name or status
  - Remove from favorites
- BottomNavigationBar for navigation between:
  - Characters
  - Favorites
- Offline support:
  - Last loaded characters list cached locally
  - Favorites stored in local storage
- Dark/Light theme with a toggle button in the AppBar
- Simple animation on adding/removing favorites (star icon scale animation)

## Architecture & Tech

- Flutter
- State management: `flutter_bloc`
- Networking: `http`
- Local storage: `shared_preferences`
- Simple layered structure:
  - `data` – models, API service, repository, local storage
  - `presentation` – BLoC/Cubit, screens, widgets
  - `core` – theme
  - `root` – root page and theme cubit

## Requirements

- Flutter SDK: **(put your exact version here, e.g. 3.24.0)**
- Dart SDK: included with Flutter

## Getting started

```bash
git clone <your-repo-url>
cd <project-folder>

flutter pub get
flutter run
