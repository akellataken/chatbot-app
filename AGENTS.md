# AGENTS.md

## Project Summary

This is a small Flutter chat UI prototype, not a fully integrated production chatbot.
The app currently runs as a single `MaterialApp` with one main screen and one primary state manager.

## Tech Stack

- Flutter + Dart (`sdk: ^3.11.3`)
- State management: `bloc` / `flutter_bloc`
- Value equality: `equatable`
- Local secure storage capability exists via `flutter_secure_storage`
- Markdown rendering: `flutter_markdown_plus`
- IDs: `uuid`

## Architecture

The app is intentionally simple and mostly centered around the active chat screen.

- Entry point: `lib/main.dart`
  - Creates `MaterialApp`
  - Uses `darkTheme`
  - Injects a single `ActiveChatPageCubit`
- Main feature: `lib/pages/active_chat_page/`
  - `active_chat_page.dart` is the main screen
  - `bloc/active_chat_page_cubit.dart` owns chat generation, cancellation, loading chats, and starting new chats
  - `widgets/` contains the page-specific UI pieces
- Service layer: `lib/services/ai_chat_service/ai_chat_service.dart`
  - Currently mocked
  - Streams a hardcoded response word-by-word
  - Has commented secure-storage API-key logic, but no real network integration yet
- Data layer: `lib/models/`
  - `UserChat` is the conversation aggregate
  - `ChatMessage` is the message entity
  - `Attachment` exists but is not a major active feature right now
- App data/constants: `lib/constants/`
  - `dummy_chats.dart` provides sample history shown in drawer/search flows
  - `themes.dart` defines custom theme extensions and both dark/light themes
  - `main.dart` currently uses only `darkTheme`

## Runtime Flow

The current user flow is:

1. App starts on `ActiveChatPage`
2. User sends a prompt from `ChatInputBox`
3. `ActiveChatPageCubit.sendNewPrompt()` appends the user message
4. Cubit creates a placeholder AI message
5. `AiChatService.getResponse()` streams text chunks
6. Cubit updates the in-progress AI message until complete

Important: this is local/mock behavior. There is no real backend, repository layer, persistence of chats, or authenticated AI provider call yet.

## Important Files

Read these first before exploring deeper:

- `lib/main.dart`
- `lib/pages/active_chat_page/active_chat_page.dart`
- `lib/pages/active_chat_page/bloc/active_chat_page_cubit.dart`
- `lib/services/ai_chat_service/ai_chat_service.dart`
- `lib/models/user_chat.dart`
- `lib/models/chat_message.dart`
- `lib/constants/dummy_chats.dart`
- `lib/constants/themes.dart`
- `pubspec.yaml`

In many cases, those files are enough to understand the whole app.

## Project Rules

- Preserve the current architecture unless the task clearly requires expansion.
- Prefer adding logic to the existing Cubit over introducing new state frameworks.
- Treat `AiChatService` as the integration seam for future real AI/provider work.
- Keep UI code inside the relevant page/widget folder under `lib/pages/`.
- Keep shared domain objects in `lib/models/`.
- Reuse `dummy_chats` only for demo/sample flows; do not mistake it for persistent storage.
- Do not assume settings, search, drawer, and tutorial flows are fully wired end-to-end; some are partial UI scaffolds.
- Be careful with model names in `AiModel`: they are UI-facing enum values, not verified live provider availability.
- If changing theming, check `ChatThemeExtension` first before adding ad hoc colors.

## Known Constraints

- README is still boilerplate and not authoritative.
- No meaningful test suite is present yet.
- The current service is mocked and does not call OpenAI or any other provider.
- `ActiveChatPageState.copyWith()` only updates a subset of fields; if you need `userName` or `userPlan` mutability, you must extend it intentionally.
- The app appears optimized for a prototype/demo more than a production architecture.

## Guidance For Future Agents

- Start by assuming this is a single-feature prototype.
- Avoid broad refactors unless the user explicitly asks for them.
- If a task mentions chat generation, read the Cubit and `AiChatService` before anything else.
- If a task mentions visuals, read `themes.dart` and the widget under the relevant page folder.
- If a task mentions chat history/search/drawer behavior, check whether the code uses `dummy_chats` or `state.currentChat`; both patterns exist.
