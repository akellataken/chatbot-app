part of 'active_chat_page_cubit.dart';

enum ChatStatus { initial, loading, success, failure }

class ActiveChatPageState extends Equatable {
  final ChatStatus status;
  final UserChat? selectedChat;
  final List<ChatMessage> messages;
  final bool isGenerating;
  final String? errorMessage;

  const ActiveChatPageState({
    this.status = ChatStatus.initial,
    this.selectedChat,
    this.messages = const [],
    this.isGenerating = false,
    this.errorMessage,
  });

  ActiveChatPageState copyWith({
    ChatStatus? status,
    UserChat? selectedChat,
    List<ChatMessage>? messages,
    bool? isGenerating,
    String? errorMessage,
  }) {
    return ActiveChatPageState(
      status: status ?? this.status,
      selectedChat: selectedChat ?? this.selectedChat,
      messages: messages ?? this.messages,
      isGenerating: isGenerating ?? this.isGenerating,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, selectedChat, messages, isGenerating, errorMessage];
}
