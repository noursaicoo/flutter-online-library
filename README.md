# 📚 Online Library App

A mobile application built with **Flutter** and **Dart** that provides users with an interactive online library experience.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/State%20Management-Provider-blue)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green)

## 📑 Table of Contents

- [Features](#-features)
- [Screenshots](#-screenshots)
- [Technologies Used](#-technologies-used)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Roadmap](#-roadmap)
- [Developer](#-developer)

## ✨ Features

- 🔐 User registration and login
- 🔍 Search for books by name
- 📖 Display book information, including images, prices, and ratings
- 🌐 API integration for retrieving and submitting data
- 🧩 State management using Provider

## 📸 Screenshots

| Login | Home | Book Details |
|---|---|---|
| ![Login](screenshots/login.png) | ![Home](screenshots/home.png) | ![Details](screenshots/details.png) |

> Add your screenshots to a `screenshots/` folder in the repo root.

## 🛠 Technologies Used

| Technology | Purpose |
|---|---|
| Flutter & Dart | Cross-platform UI and app logic |
| Provider | State management |
| Dio | HTTP client for API calls |
| REST API | Backend communication |
| JSON Parsing | Converting API responses into Dart models |

## 🏗 Architecture

The application separates concerns into dedicated layers:

- **Screens**: UI pages that the user interacts with
- **Models**: Data classes that represent books, users, and API responses
- **Providers**: State management and business logic, exposing data to the UI
- **Services**: API communication using Dio

```
UI (Screens) → Providers → Services (Dio) → REST API
                  ↓
               Models
```

## 📁 Project Structure

```
lib/
├── models/        # Data models
├── providers/     # State management (Provider)
├── screens/       # UI screens
├── services/      # API services (Dio)
└── main.dart      # App entry point
```

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Android Studio or VS Code with the Flutter extension
- An Android emulator, iOS simulator, or a physical device

### Installation

1. Clone the repository
   ```bash
   git clone https://github.com/<your-username>/<repo-name>.git
   cd <repo-name>
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Run the application
   ```bash
   flutter run
   ```

> If the app uses a custom API, set the base URL in the `services/` folder before running.

## 🧭 Roadmap

- [ ] Add favorites / wishlist
- [ ] Add book categories and filters
- [ ] Add dark mode
- [ ] Add pagination for book lists
- [ ] Add unit and widget tests
- [ ] Add offline caching

## 👤 Developer

**Nour Mohamed**

- GitHub: [[@your-username]((https://github.com/noursaicoo)]
