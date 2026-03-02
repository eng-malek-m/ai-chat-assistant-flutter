# AI Chat Assistant

A simple and clean chat application built with Flutter. This app lets you chat with an AI assistant directly - no API key required!

## What I Built

I created this app to learn Flutter and practice building real mobile applications. It's a simple chat interface where you can talk to an AI that responds to your messages.

## Features

- Send and receive messages in a clean chat interface
- Dark and Light theme support
- Messages are saved locally - they won't disappear when you close the app
- Works completely offline - no API key needed for basic chat
- Optional: You can add your own OpenAI API key for smarter responses

## Tech Stack

- **Flutter** - The framework used to build this app
- **BLoC** - For managing app state (keeping track of messages, theme, etc.)
- **SharedPreferences** - To save messages and settings on your phone
- **HTTP** - For connecting to AI services when you add an API key

## Project Structure

```
lib/
├── core/           # App constants and theme
├── data/           # Data sources and repository
├── domain/         # Message models
└── presentation/   # UI screens and widgets
```

## How to Run

1. Make sure you have Flutter installed
2. Clone the project
3. Run:
   
```
   flutter pub get
   flutter run
   
```

For Android:
```
flutter build apk
```

For Web:
```
flutter run -d chrome
```

## While Building 

While building this I get experience:
- Flutter basics and widgets
- State management with BLoC
- Clean Architecture patterns
- Local data storage
- Working with APIs

## Screenshots

Here's what the app looks like:

![AI Chat App](AI%20chat.png)

The app has a clean chat interface with:
- A message list that shows your messages and AI responses
- A text input at the bottom to type messages
- A settings page to toggle dark mode or add an API key

## License

This project is for learning purposes.
