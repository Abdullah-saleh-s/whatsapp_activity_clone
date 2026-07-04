# WhatsApp Clone

A Flutter-based WhatsApp UI clone built as a hands-on project for the **Mobile App Development** course.

## About

This app replicates the core look and feel of WhatsApp, including a dark-themed home screen with chat previews, a full chat conversation interface with message bubbles, read receipts, typing indicators, and auto-reply simulation.

Built by [Abdullah Saleh](https://github.com/Abdullah-saleh-s) — IT student, during the course taught by Eng. [Anas Al-Sabri](https://github.com/AnasAbduAlsabri).

## Screenshots

<p align="center">
  <img src="screenshots/home_screen.png" width="300" alt="Home Screen" />
  &nbsp;&nbsp;&nbsp;
  <img src="screenshots/chat_screen.png" width="300" alt="Chat Screen" />
</p>

## Features

- Dark-themed UI matching WhatsApp's design
- Chat list with contact avatars, last messages, timestamps, and unread badges
- Chat conversation screen with sent/received message bubbles
- Blue double-check read receipts on sent messages
- Typing indicator with animated dots
- Auto-reply simulation after sending a message
- Arabic (RTL) and English text support
- Bottom navigation bar (Chats, Updates, Communities, Calls)
- Settings screen with profile management

## Tech Stack

- **Flutter** (Dart)
- **Provider** for state management
- Material Design components

## Getting Started

```bash
git clone https://github.com/Abdullah-saleh-s/whats-app-clone.git
cd whats-app-clone
flutter pub get
flutter run
```

## Project Structure

```
lib/
├── main.dart                  # App entry point
├── whats_app_home.dart        # Home screen with chat list
├── chat_summary_widget.dart   # Chat preview row widget
├── custom_search_widget.dart  # Search bar widget
├── models/
│   ├── chat_data_model.dart       # Chat contact data model
│   ├── chat_message_model.dart    # Individual message model
│   └── setting_model.dart         # App settings (Provider)
└── screens/
    ├── chat_details_screen.dart   # Chat conversation UI
    ├── chats_screen.dart
    ├── calls_screen.dart
    ├── groups_screen.dart
    ├── recents_screen.dart
    └── setting_screen.dart
```

## License

This project is for educational purposes.