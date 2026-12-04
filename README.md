# Panerio Mobile Programming

A Facebook-inspired mobile application developed using **Flutter and Dart** as part of the Mobile Programming laboratory activities at National University – Manila.

## Project Overview

This project demonstrates the development of a mobile social media interface inspired by Facebook. It includes a newsfeed, reusable post components, notifications, and a profile section.

The application uses reusable Flutter widgets to organize its interface and maintain a consistent design.

## Features

- **Home / Newsfeed** – Displays image posts and shared posts.
- **Notifications** – Displays notifications using a dedicated notification screen.
- **Profile** – Includes a profile screen accessible through the bottom navigation.
- **Bottom Navigation** – Provides navigation between Home, Notifications, and Profile.
- **Reusable Widgets** – Uses custom widgets for newsfeed cards, shared posts, buttons, and profile information.

## Technologies Used

- Flutter
- Dart
- Visual Studio Code
- Git and GitHub

## Project Structure

```text
lib/
├── main.dart
├── constant.dart
├── screens/
│   ├── home_screen.dart
│   ├── newsfeed_screen.dart
│   ├── notification_screen.dart
│   └── profile_screen.dart
└── widgets/
    ├── custom_button.dart
    ├── custom_info.dart
    ├── custom_text.dart
    ├── newsfeed_card.dart
    ├── notification.dart
    └── shared_post_card.dart

assets/
└── images/
```

## Laboratory Activity 3A: Layout Widgets

This activity focuses on improving the application's layout by using reusable widgets and organizing the user interface.

The profile section is designed to be enhanced with additional profile information and layout components while keeping the existing application structure.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code or another Flutter-compatible IDE

### Installation

1. Clone the repository:

```bash
git clone https://github.com/lexyian/panerio_mobprog.git
```

2. Open the project folder:

```bash
cd panerio_mobprog
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Repository

GitHub: https://github.com/lexyian/panerio_mobprog

---

**Developed by:** Ethylhexyl Eve B. Panerio  
**Course:** BS Information Technology – Mobile and Web Application  
**Institution:** National University – Manila
