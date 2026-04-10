import 'package:chatbot_app/app_routes.dart';
import 'package:chatbot_app/models/enums/ai_models.dart';

import 'package:chatbot_app/pages/active_chat_page/bloc/active_chat_page_cubit.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_with_messages/chat_with_messages.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_header_row.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_search_header.dart';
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

  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<String> _matchedMessageIds = [];
  int _currentMatchIndex = 0;
  String? _scrollToMessageId;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<ActiveChatPageCubit>();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _matchedMessageIds = [];
        _currentMatchIndex = 0;
        _scrollToMessageId = null;
      });
      return;
    }

    final messages = _bloc.state.currentChat?.messages ?? [];
    final lowerQuery = query.toLowerCase();

    final matches = messages
        .where((m) => m.text.toLowerCase().contains(lowerQuery))
        .map((m) => m.id)
        .toList();

    setState(() {
      _matchedMessageIds = matches;
      _currentMatchIndex = 0;
      if (matches.isNotEmpty) {
        _scrollToMessageId = matches[_currentMatchIndex];
      } else {
        _scrollToMessageId = null;
      }
    });
  }

  void _onNextMatch() {
    if (_matchedMessageIds.isEmpty) return;
    setState(() {
      _currentMatchIndex = (_currentMatchIndex + 1) % _matchedMessageIds.length;
      _scrollToMessageId = _matchedMessageIds[_currentMatchIndex];
    });
  }

  void _onPreviousMatch() {
    if (_matchedMessageIds.isEmpty) return;
    setState(() {
      _currentMatchIndex =
          (_currentMatchIndex - 1 + _matchedMessageIds.length) %
          _matchedMessageIds.length;
      _scrollToMessageId = _matchedMessageIds[_currentMatchIndex];
    });
  }

  void _closeSearch() {
    setState(() {
      _isSearching = false;
      _searchController.clear();
      _matchedMessageIds = [];
      _currentMatchIndex = 0;
      _scrollToMessageId = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      drawer: BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
        buildWhen: (previous, current) => previous.chats != current.chats,
        builder: (context, state) {
          return AppDrawer(
            userName: _bloc.state.userName,
            userPlan: _bloc.state.userPlan,
            chats: state.chats,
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
                    chats: state.chats,
                    onChatSelected: (chat) {
                      Navigator.pop(context); // close search page
                      _bloc.loadChat(chat);
                    },
                  ),
                ),
              );
            },
            onUpgradePlanPressed: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.paywall);
            },
            onChatSelected: (chat) {
              Navigator.pop(context);
              _bloc.loadChat(chat);
            },
          );
        },
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_isSearching)
                ChatSearchHeader(
                  searchController: _searchController,
                  onClose: _closeSearch,
                  onNext: _onNextMatch,
                  onPrevious: _onPreviousMatch,
                  matchCount: _matchedMessageIds.length,
                  currentMatchIndex: _currentMatchIndex,
                  onSearchChanged: _onSearchChanged,
                )
              else
                BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
                  buildWhen: (previous, current) =>
                      previous.currentChat != current.currentChat,
                  builder: (context, state) {
                    final showSearchButton = state.status != ChatStatus.initial;
                    return ChatHeaderRow(
                      title: state.currentChat?.title ?? 'New Chat',
                      onMenuPressed: () => Scaffold.of(context).openDrawer(),
                      showSearchButton: showSearchButton,
                      onSearchPressed: showSearchButton
                          ? () {
                              setState(() {
                                _isSearching = true;
                              });
                            }
                          : null,
                    );
                  },
                ),
              Expanded(
                child: BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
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
                          scrollToMessageId: _scrollToMessageId,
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
                buildWhen: (previous, current) =>
                    previous.status != current.status,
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
                buildWhen: (previous, current) =>
                    previous.isGenerating != current.isGenerating,
                builder: (context, state) {
                  return ChatInputBox(
                    isGenerating: state.isGenerating,
                    onInputSent: (prompt, model, attachments) => _bloc
                        .sendNewPrompt(
                          prompt,
                          model,
                          attachments: attachments,
                        ),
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
