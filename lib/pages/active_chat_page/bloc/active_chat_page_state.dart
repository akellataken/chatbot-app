part of 'active_chat_page_cubit.dart';

enum ChatStatus { initial, loading, success, failure }

class ActiveChatPageState extends Equatable {
  final String userName;
  final Plans userPlan;
  final ChatStatus status;
  final UserChat? currentChat;
  final bool isGenerating;
  final String? Function()? errorMessage;

  const ActiveChatPageState({
    this.userName = 'unknown',
    this.userPlan = Plans.free,
    this.status = ChatStatus.initial,
    this.currentChat,
    this.isGenerating = false,
    this.errorMessage,
  });

  ActiveChatPageState copyWith({
    String? Function()? userName,
    ChatStatus? status,
    UserChat? Function()? currentChat,
    bool? isGenerating,
    String? Function()? errorMessage,
  }) {
    return ActiveChatPageState(
      userName: userName != null ? userName()! : this.userName,
      status: status ?? this.status,
      currentChat: currentChat != null ? currentChat() : this.currentChat,
      isGenerating: isGenerating ?? this.isGenerating,
      errorMessage: errorMessage != null
          ? () => errorMessage()
          : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [userName, status, currentChat, isGenerating, errorMessage];
}
