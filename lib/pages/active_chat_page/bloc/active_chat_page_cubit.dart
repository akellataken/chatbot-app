import 'package:bloc/bloc.dart';
import 'package:chatbot_app/models/chat_message.dart';
import 'package:chatbot_app/service/ai_chat_service/ai_chat_service.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

part 'active_chat_page_state.dart';

class ActiveChatPageCubit extends Cubit<ActiveChatPageState> {
  final _aiChatService = AiChatService();

  ActiveChatPageCubit() : super(ActiveChatPageState());
  void sendNewPrompt(String prompt, String selectedModel) async {
    // Add user message and capture new state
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
      // Create AI message once
      final aiMessageId = const Uuid().v4();
      String currentMessage = "";

      // Create AI message with empty text and capture new state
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

      final streamResponse = _aiChatService.getResponse(prompt, selectedModel);

      await for (final chunk in streamResponse) {
        currentMessage += chunk;

        // Create NEW ChatMessage objects with updated text using currentState
        final updatedMessages = currentState.messages.map((msg) {
          if (msg.id == aiMessageId) {
            return ChatMessage(
              id: msg.id,
              text: currentMessage,
              isUserMessage: msg.isUserMessage,
              isComplete: false,
              attachments: msg.attachments,
            );
          }
          return ChatMessage(
            id: msg.id,
            text: msg.text,
            isUserMessage: msg.isUserMessage,
            isComplete: msg.isComplete,
            attachments: msg.attachments,
          );
        }).toList();

        currentState = currentState.copyWith(
          status: ChatStatus.loading,
          isGenerating: true,
          messages: updatedMessages,
        );
        emit(currentState);
      }

      // Mark as complete with final message
      final finalMessages = currentState.messages.map((msg) {
        if (msg.id == aiMessageId) {
          return ChatMessage(
            id: msg.id,
            text: currentMessage,
            isUserMessage: msg.isUserMessage,
            isComplete: true,
            attachments: msg.attachments,
          );
        }
        return ChatMessage(
          id: msg.id,
          text: msg.text,
          isUserMessage: msg.isUserMessage,
          isComplete: msg.isComplete,
          attachments: msg.attachments,
        );
      }).toList();

      emit(
        currentState.copyWith(
          status: ChatStatus.success,
          isGenerating: false,
          messages: finalMessages,
        ),
      );
    } catch (e) {
      emit(
        currentState.copyWith(status: ChatStatus.failure, isGenerating: false),
      );
    }
  }
}
