# Amy - Your Smart AI Assistant

Amy is a beautiful, modern AI assistant built with Flutter that provides intelligent conversations, smart reminders, voice interactions, and creative assistance.

## Features

### 🤖 AI Conversations
- Engage in meaningful conversations with Amy
- Get help with various tasks and questions
- Creative writing and coding assistance
- Context-aware responses

### ⏰ Smart Reminders
- Create and manage reminders
- Set custom dates and times
- Mark reminders as completed
- Visual status indicators (overdue, due soon, etc.)

### 🎤 Voice Assistant
- Voice-to-text interaction
- Hands-free operation
- Voice command support
- Real-time voice feedback

### 👤 User Profile
- Google Sign-In integration
- User profile management
- Settings and preferences
- Dark/Light theme support

## Tech Stack

- **Frontend**: Flutter (Mobile & Web)
- **Authentication**: Firebase Auth + Google Sign-In
- **AI Core**: OpenAI GPT API (to be integrated)
- **Database**: SQL Server (for user data)
- **State Management**: Provider
- **UI**: Material Design 3 + Custom Theme

## Getting Started

### Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Firebase project setup

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd amy
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Firebase:
   - Create a Firebase project
   - Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Enable Google Sign-In in Firebase Console

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── chat_message.dart
│   └── reminder.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   ├── chat_provider.dart
│   └── reminder_provider.dart
├── screens/                  # UI screens
│   ├── splash_screen.dart
│   ├── auth/
│   │   └── login_screen.dart
│   └── home/
│       └── home_screen.dart
├── widgets/                  # Reusable widgets
│   ├── chat_widget.dart
│   ├── reminder_widget.dart
│   ├── voice_widget.dart
│   └── profile_widget.dart
└── utils/
    └── theme.dart           # App theme configuration
```

## Features in Detail

### Authentication
- Secure Google Sign-In integration
- User session management
- Profile data persistence

### Chat Interface
- Real-time message bubbles
- Typing indicators
- Message timestamps
- Quick action buttons

### Reminder System
- Intuitive reminder creation
- Date/time picker integration
- Visual status indicators
- Swipe-to-delete functionality

### Voice Integration
- Speech-to-text conversion
- Voice command recognition
- Audio feedback
- Background processing

## UI/UX Design

- **Modern Design**: Material Design 3 principles
- **Responsive**: Works on mobile and web
- **Accessible**: Screen reader support
- **Animations**: Smooth transitions and micro-interactions
- **Themes**: Light and dark mode support

## Future Enhancements

- [ ] OpenAI GPT API integration
- [ ] SQL Server database setup
- [ ] Push notifications
- [ ] Offline support
- [ ] Multi-language support
- [ ] Advanced voice commands
- [ ] Calendar integration
- [ ] File sharing capabilities

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the repository or contact the development team.

---

**Amy** - Making AI assistance beautiful and accessible! 🚀
