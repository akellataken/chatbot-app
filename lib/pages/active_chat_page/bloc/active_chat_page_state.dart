part of 'active_chat_page_cubit.dart';

enum ChatStatus { initial, loading, success, failure }

class ActiveChatPageState extends Equatable {
  final String userName;
  final Plans userPlan;
  final ChatStatus status;
  final UserChat? Function()? selectedChat;
  final List<ChatMessage> messages;
  final bool isGenerating;
  final String? Function()? errorMessage;

  const ActiveChatPageState({
    this.userName = 'unknown',
    this.userPlan = Plans.free,
    this.status = ChatStatus.initial,
    this.selectedChat,
    this.messages = const [],
    this.isGenerating = false,
    this.errorMessage,
  });

  ActiveChatPageState copyWith({
    ChatStatus? status,
    UserChat? Function()? selectedChat,
    List<ChatMessage>? messages,
    bool? isGenerating,
    String? Function()? errorMessage,
  }) {
    return ActiveChatPageState(
      status: status ?? this.status,
      selectedChat: selectedChat != null
          ? () => selectedChat()
          : this.selectedChat,
      messages: messages ?? this.messages,
      isGenerating: isGenerating ?? this.isGenerating,
      errorMessage: errorMessage != null
          ? () => errorMessage()
          : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    selectedChat,
    messages,
    isGenerating,
    errorMessage,
  ];
}
