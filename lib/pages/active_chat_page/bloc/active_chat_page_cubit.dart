import 'package:bloc/bloc.dart';
import 'package:chatbot_app/models/enums/ai_models.dart';
import 'package:chatbot_app/models/chat_message.dart';
import 'package:chatbot_app/models/enums/plans.dart';
import 'package:chatbot_app/models/user_chat.dart';
import 'package:chatbot_app/service/ai_chat_service/ai_chat_service.dart';
import 'package:equatable/equatable.dart';
import 'dart:developer';
import 'package:uuid/uuid.dart';

part 'active_chat_page_state.dart';

class ActiveChatPageCubit extends Cubit<ActiveChatPageState> {
  final AiChatService _aiChatService;

  ActiveChatPageCubit({AiChatService? aiChatService})
    : _aiChatService = aiChatService ?? AiChatService(),
      super(ActiveChatPageState());

  bool _cancelCurrentGeneration = false;
  int _generationId = 0;

  Future<void> sendNewPrompt(String prompt, AiModel model) async {
    _generationId++;
    final currentGeneration = _generationId;
    _cancelCurrentGeneration = false;
    var currentState = state.copyWith(
      status: ChatStatus.loading,
      isGenerating: true,
      messages: List.from(state.messages)
        ..add(
          ChatMessage(id: const Uuid().v4(), text: prompt, isUserMessage: true),
        ),
    );
    emit(currentState);

    try {
      final aiMessageId = const Uuid().v4();
      String currentMessage = "";

      currentState = currentState.copyWith(
        status: ChatStatus.loading,
        isGenerating: true,
        messages: List.from(currentState.messages)
          ..add(
            ChatMessage(
              id: aiMessageId,
              text: '',
              isUserMessage: false,
              isComplete: false,
            ),
          ),
      );
      emit(currentState);

      final streamResponse = _aiChatService.getResponse(prompt, model.apiName);

      await for (final chunk in streamResponse) {
        if (currentGeneration != _generationId) return;
        if (_cancelCurrentGeneration) break;

        currentMessage += chunk;
        final updatedMessages = _updateMessage(
          currentState.messages,
          aiMessageId,
          text: currentMessage,
        );
        currentState = currentState.copyWith(messages: updatedMessages);
        emit(currentState);
      }

      if (currentGeneration != _generationId) return;

      final finalMessages = _updateMessage(
        currentState.messages,
        aiMessageId,
        text: currentMessage,
        isComplete: true,
      );

      emit(
        currentState.copyWith(
          status: ChatStatus.success,
          isGenerating: false,
          messages: finalMessages,
        ),
      );
    } catch (e) {
      if (currentGeneration != _generationId) return;
      log('AiChatService error: $e', name: 'ActiveChatPageCubit');
      emit(
        currentState.copyWith(
          status: ChatStatus.failure,
          isGenerating: false,
          errorMessage: () => e.toString(),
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
    emit(state.copyWith(
      status: ChatStatus.initial,
      selectedChat: () => null,
      messages: const [],
      isGenerating: false,
      errorMessage: () => null,
    ));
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
