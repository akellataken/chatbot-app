import 'package:chatbot_app/models/enums/ai_models.dart';
import 'package:chatbot_app/models/user_chat.dart';
import 'package:chatbot_app/pages/active_chat_page/bloc/active_chat_page_cubit.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_with_messages/chat_with_messages.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_header_row.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_input_box.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/new_chat_placeholder.dart';
import 'package:chatbot_app/pages/app_drawer/app_drawer.dart';
import 'package:chatbot_app/pages/search_chats_page/search_chats_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActiveChatPage extends StatefulWidget {
  const ActiveChatPage({super.key});

  @override
  State<ActiveChatPage> createState() => _ActiveChatPageState();
}

class _ActiveChatPageState extends State<ActiveChatPage> {
  late final ActiveChatPageCubit _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<ActiveChatPageCubit>();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dummyChats = [
      UserChat(
        id: '1',
        title: 'Chat with exceptionally long name that might not fit in drawer',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        lastUsedModel: 'gpt-5.4',
      ),
      UserChat(
        id: '2',
        title: 'Chat with short name',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        lastUsedModel: 'gpt-5.4',
      ),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: true,
      drawer: AppDrawer(
        userName: _bloc.state.userName,
        userPlan: _bloc.state.userPlan,
        chats: dummyChats,
        onNewChat: () {
          Navigator.pop(context);
          _bloc.startNewChat();
        },
        onSearch: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SearchChatsPage(
                chats: dummyChats,
                onChatSelected: (chat) {
                  Navigator.pop(context); // close search page
                  // TODO: Handle chat selection
                },
              ),
            ),
          );
        },
        onSettings: () {
          Navigator.pop(context);
          // TODO: Handle settings navigation
        },
        onChatSelected: (chat) {
          Navigator.pop(context);
          // TODO: Handle chat selection
        },
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
                buildWhen: (previous, current) => previous.currentChat != current.currentChat,
                builder: (context, state) {
                  return ChatHeaderRow(
                    title: state.currentChat?.title ?? 'New Chat',
                    onMenuPressed: () => Scaffold.of(context).openDrawer(),
                    onSearchPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SearchChatsPage(
                            chats: dummyChats,
                            onChatSelected: (chat) {
                              Navigator.pop(context); // close search page
                              // TODO: handle chat selection
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              Expanded(
                child: BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
                  buildWhen: (previous, current) => previous.status != current.status || previous.currentChat?.messages != current.currentChat?.messages,
                  builder: (context, state) {
                    Widget child;
                    switch (state.status) {
                      case ChatStatus.initial:
                        child = NewChatPlaceholder(
                          key: const ValueKey('new_chat_placeholder'),
                          userName: state.userName,
                          onExamplePromptPress: _onExamplePromptPressed,
                        );
                        break;
                      default:
                        child = ChatWithMessages(
                          key: const ValueKey('chat_with_messages'),
                          messages: state.currentChat?.messages ?? const [],
                        );
                    }
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: child,
                    );
                  },
                ),
              ),
              BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
                buildWhen: (previous, current) => previous.status != current.status,
                builder: (context, state) {
                  if (state.status == ChatStatus.initial) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          'AI can make mistakes. Always double-check the results.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
              BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
                buildWhen: (previous, current) => previous.isGenerating != current.isGenerating,
                builder: (context, state) {
                  return ChatInputBox(
                    isGenerating: state.isGenerating,
                    onInputSent: (prompt, model) => _bloc.sendNewPrompt(prompt, model),
                    onStopGeneration: () => _bloc.stopGeneration(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onExamplePromptPressed(String prompt) {
    _bloc.sendNewPrompt(prompt, AiModel.gpt54);
  }
}
