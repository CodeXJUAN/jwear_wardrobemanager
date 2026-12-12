# JWEAR - Wardrobe Manager

JWEAR is a wardrobe management application developed with Flutter as a final project. It allows users to add clothing items and view them in a list, where they can edit or delete individual items.

## Table of Contents

- [JWEAR - Wardrobe Manager](#jwear---wardrobe-manager)
  - [Table of Contents](#table-of-contents)
  - [About the Project](#about-the-project)
  - [Features](#features)
  - [Technology Stack](#technology-stack)
  - [Getting Started](#getting-started)
    - [Prerequisites](#prerequisites)
    - [Installation](#installation)
  - [Project Structure](#project-structure)
  - [Localization](#localization)

## About the Project

This application simulates a wardrobe management system that allows users to list, view, create, edit, and delete clothing items. It includes a user authentication system to protect management features, as well as a QR code scanner for looking up products or quickly adding new items. Data is stored locally in a JSON file.

## Features

- **Clothing List**: View a list of all available clothing items.
- **Item Details**: Access a screen displaying detailed information about each clothing item.
- **Authentication-Based Actions**: Authenticated users can add, edit, and delete clothing items.
- **User Authentication**: User registration and login system.
- **QR Code Scanner**:
    - Scan a QR code containing a clothing item's ID to view its details.
    - Scan a QR code containing JSON data to pre-fill the form for a new clothing item.
- **Multilingual Support**: Available in Spanish, Catalan, and English.

## Technology Stack

The project is built using the following technologies and main packages:

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **QR Scanner**: [mobile_scanner](https://pub.dev/packages/mobile_scanner)
- **Data Persistence**: [path_provider](https://pub.dev/packages/path_provider) for local JSON storage.
- **ID Generation**: [uuid](https://pub.dev/packages/uuid)
- **Localization**: [flutter_localizations](https://api.flutter.dev/flutter/flutter_localizations/flutter_localizations-library.html) and [intl](https://pub.dev/packages/intl)

## Getting Started

Follow these steps to set up and run a local copy of the project.

### Prerequisites

Make sure you have the Flutter SDK installed on your machine. You can find installation instructions in the [official Flutter documentation](https://docs.flutter.dev/get-started/install).

### Installation

1. Clone the repository:
    ```sh
    git clone https://URL_DEL_REPOSITORIO.git
    ```

2. Navigate to the project directory:
    ```sh
    cd treballfinalflutter
    ```

3. Install the dependencies:
    ```sh
    flutter pub get
    ```

4. Run the application:
    ```sh
    flutter run
    ```

## Project Structure

The main source code is located in the `lib/` directory and is organized as follows:

```
lib/
├── main.dart             # Application entry point
├── localization/         # Localization files (.arb and generated .dart files)
├── models/               # Data models (ClothingItem, User)
├── providers/            # Business logic and state management
├── screens/              # Widgets representing the app's screens
└── widgets/              # Reusable widgets (AppDrawer, ClothingItemCard, etc.)
```

## Localization

The application uses the `flutter_localizations` package to manage content in multiple languages.

- Text strings are defined in `.arb` files inside `lib/localization`.
- The configuration file is `l10n.yaml`.
- The language can be changed from the application's side menu.
