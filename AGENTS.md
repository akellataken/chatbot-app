# Agent Guidelines - Chatbot App

## Primary Goal
**Minimize tool calls and file reads to preserve tokens.** Before reading any file, infer what you need from context. Only read when absolutely necessary for implementation.

## Project Overview

**Flutter chatbot app** with Firebase backend. Uses BLoC pattern for state management. Features AI chat conversations with multiple model support.

### Key Technologies
- **State Management**: flutter_bloc (Cubit pattern)
- **Backend**: Firebase Auth, Cloud Firestore
- **Local Storage**: sqflite (messages cache), flutter_secure_storage (tokens)
- **Auth**: Firebase Auth + Google Sign-In
- **UI**: Material Design (dark theme), flutter_markdown_plus

### Project Structure (lib/)
```
lib/
├── main.dart                 # App entry, AuthGate, SplashScreen
├── app_routes.dart           # Route constants
├── firebase_options.dart     # Firebase configuration
├── constants/
│   ├── themes.dart           # Dark theme definition
│   ├── styles.dart           # Shared styles
│   └── dummy_chats.dart      # Sample data
├── models/
│   ├── chat_message.dart     # Message model
│   ├── user_chat.dart        # Chat thread model
│   ├── user_data.dart        # User profile
│   ├── attachment.dart       # File attachments
│   └── enums/
│       ├── plans.dart        # Subscription plans
│       └── ai_models.dart    # AI model options
├── pages/
│   ├── auth_page/            # Firebase/Google sign-in
│   └── active_chat_page/     # Main chat UI with BLoC
│       └── bloc/              # ActiveChatPageCubit
├── services/                 # Business logic services
└── extensions/               # Dart extensions
```

## Development Rules

### Before Implementing
1. Check if similar code exists in the codebase using `fs_search`
2. Use grep-style search for function/variable names instead of reading files
3. Read only the specific section needed, not entire files

### Code Style
- Use `const` constructors where possible
- Prefer `Cubit` over `Bloc` for simpler state (no events needed)
- Use `Equatable` for model equality
- Dark theme is the default

### File Access Priority
1. **Read nothing** if the request is simple (e.g., renaming, style changes)
2. **Read one file** for localized changes
3. **Read multiple files only if** implementing cross-cutting concerns

### When Reading Is Required
- Complex bug fixes requiring flow understanding
- Adding new features that touch multiple layers
- Modifying BLoC/Cubit state logic

### Testing
- Run `flutter test` after changes
- Check iOS build: `flutter build ios --simulator --no-codesign`
- Check Android build: `flutter build apk --debug`

## Common Patterns

### Adding a New Page
1. Create page in `lib/pages/`
2. Add route in `app_routes.dart`
3. Register in `main.dart` routes map

### Adding State
1. Create Cubit in `bloc/` subdirectory
2. Use `context.read<CubitName>()` to access
3. Wrap widget tree with `BlocProvider`

### Firebase Operations
- Use `FirebaseAuth.instance` for auth state
- Firestore collections: `users`, `chats`, `messages`
- Handle offline gracefully with local sqflite cache

## Quick Reference

| Task | Action |
|------|--------|
| UI change | Read single page file, edit, done |
| State bug | Read Cubit, check model, fix |
| New feature | Read main.dart + relevant page + model, implement |
| Build issue | Run `flutter doctor`, check platform config |
