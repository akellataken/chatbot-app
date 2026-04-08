import 'package:bloc/bloc.dart';
import 'package:chatbot_app/models/attachment.dart';
import 'package:chatbot_app/models/enums/ai_models.dart';
import 'package:chatbot_app/models/chat_message.dart';
import 'package:chatbot_app/models/enums/plans.dart';
import 'package:chatbot_app/models/user_chat.dart';
import 'package:chatbot_app/services/ai_chat_service/ai_chat_service.dart';
import 'package:chatbot_app/services/ai_chat_service/mock_ai_chat_service.dart';
import 'package:chatbot_app/services/local_db_service/local_database_service.dart';
import 'package:equatable/equatable.dart';
import 'dart:developer';
import 'package:uuid/uuid.dart';

part 'active_chat_page_state.dart';

class ActiveChatPageCubit extends Cubit<ActiveChatPageState> {
  final AiChatService _aiChatService;
  final LocalDatabaseService _localDbService;
  final String _currentUserId;

  ActiveChatPageCubit({
    AiChatService? aiChatService,
    LocalDatabaseService? localDbService,
    required String currentUserId,
    String? initialUserName,
  })  : _aiChatService = aiChatService ?? MockAiChatService(),
        _localDbService = localDbService ?? LocalDatabaseService(),
        _currentUserId = currentUserId,
        super(ActiveChatPageState(userName: initialUserName ?? 'unknown')) {
    _loadUserData();
    _loadChats();
  }

  bool _cancelCurrentGeneration = false;
  int _generationId = 0;

  Future<void> _loadUserData() async {
    final userData = await _localDbService.getUser();
    if (userData != null && !isClosed) {
      emit(state.copyWith(userName: userData.displayName ?? state.userName));
    }
  }

  Future<void> _loadChats() async {
    final chats = await _localDbService.getAllChats(_currentUserId);
    if (!isClosed) {
      emit(state.copyWith(chats: chats));
    }
  }

  void _updateChatsList(UserChat currentChat) {
    final chats = state.chats;
    final existingIndex = chats.indexWhere((c) => c.id == currentChat.id);
    List<UserChat> updatedChats;

    if (existingIndex != -1) {
      updatedChats = List.from(chats)..[existingIndex] = currentChat;
    } else {
      updatedChats = [currentChat, ...chats];
    }

    // Sort by updated_at DESC (most recent first)
    updatedChats.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    emit(state.copyWith(chats: updatedChats));
  }

  Future<void> loadUserFromFirebase(String? displayName) async {
    if (displayName != null && !isClosed) {
      emit(state.copyWith(userName: displayName));
    }
  }

  Future<void> sendNewPrompt(
    String prompt,
    AiModel model, {
    List<Attachment> attachments = const [],
  }) async {
    _generationId++;
    final currentGeneration = _generationId;
    _cancelCurrentGeneration = false;

    UserChat chat =
        state.currentChat ??
        UserChat(
          id: const Uuid().v4(),
          title: prompt.trim().isNotEmpty
              ? prompt.trim()
              : attachments.first.filename,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          lastUsedModel: model.apiName,
        );

    var currentState = state.copyWith(
      status: ChatStatus.loading,
      isGenerating: true,
      currentChat: chat.copyWith(
        messages: List.from(chat.messages)
          ..add(
            ChatMessage(
              id: const Uuid().v4(),
              text: prompt,
              isUserMessage: true,
              attachments: attachments,
            ),
          ),
      ),
    );
    emit(currentState);

    await _localDbService.saveChat(_currentUserId, currentState.currentChat!);
    _updateChatsList(currentState.currentChat!);
    currentState = state;

    try {
      final aiMessageId = const Uuid().v4();
      String currentMessage = "";

      currentState = currentState.copyWith(
        status: ChatStatus.loading,
        isGenerating: true,
        currentChat: currentState.currentChat!.copyWith(
          messages: List.from(currentState.currentChat!.messages)
            ..add(
              ChatMessage(
                id: aiMessageId,
                text: '',
                isUserMessage: false,
                isComplete: false,
              ),
            ),
        ),
      );
      emit(currentState);

      final streamResponse = _aiChatService.getResponse(
        prompt: prompt,
        model: model.apiName,
        attachments: attachments,
      );

      int lastEmitTime = DateTime.now().millisecondsSinceEpoch;

      await for (final chunk in streamResponse) {
        if (currentGeneration != _generationId) return;
        if (_cancelCurrentGeneration) break;

        currentMessage += chunk;

        final now = DateTime.now().millisecondsSinceEpoch;
        if (now - lastEmitTime > 100) {
          final updatedMessages = _updateMessage(
            currentState.currentChat!.messages,
            aiMessageId,
            text: currentMessage,
          );
          currentState = currentState.copyWith(
            currentChat: currentState.currentChat!.copyWith(
              messages: updatedMessages,
            ),
          );
          emit(currentState);
          lastEmitTime = now;
        }
      }

      if (currentGeneration != _generationId) return;

      final finalMessages = _updateMessage(
        currentState.currentChat!.messages,
        aiMessageId,
        text: currentMessage,
        isComplete: true,
      );

      final finalChat = currentState.currentChat!.copyWith(
        messages: finalMessages,
        updatedAt: DateTime.now(),
      );

      await _localDbService.saveChat(_currentUserId, finalChat);
      _updateChatsList(finalChat);
      currentState = state.copyWith(currentChat: finalChat);

      emit(
        currentState.copyWith(
          status: ChatStatus.success,
          isGenerating: false,
          currentChat: finalChat,
          clearErrorMessage: true,
        ),
      );
    } catch (e) {
      if (currentGeneration != _generationId) return;
      log('AiChatService error: $e', name: 'ActiveChatPageCubit');
      emit(
        currentState.copyWith(
          status: ChatStatus.failure,
          isGenerating: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void stopGeneration() {
    _cancelCurrentGeneration = true;
    emit(state.copyWith(isGenerating: false));
  }

  void startNewChat() {
    _generationId++;
    _cancelCurrentGeneration = true;
    emit(
      state.copyWith(
        status: ChatStatus.initial,
        clearCurrentChat: true,
        isGenerating: false,
        clearErrorMessage: true,
      ),
    );
  }

  void loadChat(UserChat chat) {
    _generationId++;
    _cancelCurrentGeneration = true;
    emit(
      state.copyWith(
        status: ChatStatus.success,
        currentChat: chat,
        isGenerating: false,
        clearErrorMessage: true,
      ),
    );
  }

  List<ChatMessage> _updateMessage(
    List<ChatMessage> messages,
    String targetId, {
    String? text,
    bool? isComplete,
  }) {
    return [
      for (final msg in messages)
        if (msg.id == targetId)
          msg.copyWith(text: text, isComplete: isComplete)
        else
          msg,
    ];
  }
}
