part of 'active_chat_page_cubit.dart';

enum ChatStatus { initial, loading, success, failure }

class ActiveChatPageState extends Equatable {
  final String userName;
  final Plans userPlan;
  final ChatStatus status;
  final UserChat? currentChat;
  final List<UserChat> chats;
  final bool isGenerating;
  final String? Function()? errorMessage;

  const ActiveChatPageState({
    this.userName = 'unknown',
    this.userPlan = Plans.free,
    this.status = ChatStatus.initial,
    this.currentChat,
    this.chats = const [],
    this.isGenerating = false,
    this.errorMessage,
  });

  ActiveChatPageState copyWith({
    String? Function()? userName,
    ChatStatus? status,
    UserChat? Function()? currentChat,
    List<UserChat>? chats,
    bool? isGenerating,
    String? Function()? errorMessage,
  }) {
    return ActiveChatPageState(
      userName: userName != null ? userName()! : this.userName,
      status: status ?? this.status,
      currentChat: currentChat != null ? currentChat() : this.currentChat,
      chats: chats ?? this.chats,
      isGenerating: isGenerating ?? this.isGenerating,
      errorMessage: errorMessage != null
          ? () => errorMessage()
          : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [userName, status, currentChat, chats, isGenerating, errorMessage];
}
