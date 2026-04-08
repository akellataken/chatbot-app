part of 'active_chat_page_cubit.dart';

enum ChatStatus { initial, loading, success, failure }

class ActiveChatPageState extends Equatable {
  final String userName;
  final Plans userPlan;
  final ChatStatus status;
  final UserChat? currentChat;
  final List<UserChat> chats;
  final bool isGenerating;
  final String? errorMessage;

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
    String? userName,
    Plans? userPlan,
    ChatStatus? status,
    UserChat? currentChat,
    bool clearCurrentChat = false,
    List<UserChat>? chats,
    bool? isGenerating,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return ActiveChatPageState(
      userName: userName ?? this.userName,
      userPlan: userPlan ?? this.userPlan,
      status: status ?? this.status,
      currentChat: clearCurrentChat ? null : currentChat ?? this.currentChat,
      chats: chats ?? this.chats,
      isGenerating: isGenerating ?? this.isGenerating,
      errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    userName,
    userPlan,
    status,
    currentChat,
    chats,
    isGenerating,
    errorMessage,
  ];
}
