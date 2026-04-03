import 'package:chatbot_app/pages/active_chat_page/bloc/active_chat_page_cubit.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_with_messages/chat_with_messages.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_header_row.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_input_box.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/new_chat_placeholder.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActiveChatPage extends StatefulWidget {
  const ActiveChatPage({super.key});

  @override
  State<ActiveChatPage> createState() => _ActiveChatPageState();
}

class _ActiveChatPageState extends State<ActiveChatPage>
    with SingleTickerProviderStateMixin {
  late final ActiveChatPageCubit _bloc;
  late final AnimationController _animationController;
  late final Animation<double> _animation;
  
  String _selecetedModel = 'gpt-5.4';
  bool _isDrawerOpen = false;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<ActiveChatPageCubit>();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleDrawer() {
    setState(() {
      _isDrawerOpen = !_isDrawerOpen;
      if (_isDrawerOpen) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _closeDrawer() {
    if (_isDrawerOpen) {
      setState(() {
        _isDrawerOpen = false;
        _animationController.reverse();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // Main content
          GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ChatHeaderRow(
                    title: 'Referencing the number of deputees',
                    onMenuPressed: _toggleDrawer,
                  ),
                  Expanded(
                    child: BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
                      builder: (context, state) {
                        switch (state.status) {
                          case ChatStatus.initial:
                            return NewChatPlaceholder(
                              userName: 'akella',
                              onExamplePromptPress: _onExamplePromptPressed,
                            );
                          default:
                            return ChatWithMessages(messages: state.messages);
                        }
                      },
                    ),
                  ),
                  BlocBuilder<ActiveChatPageCubit, ActiveChatPageState>(
                    builder: (context, state) {
                      if (state.status == ChatStatus.initial) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 8),
                            child: Text(
                              'AI can make mistakes. Always double-check the results.',
                              style: TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          // Bottom navigation bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ChatInputBox(
              onInputSent: (prompt) =>
                  _bloc.sendNewPrompt(prompt, _selecetedModel),
            ),
          ),
          // Animated drawer overlay
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              if (_animation.value == 0) {
                return const SizedBox.shrink();
              }
              return AppDrawer(
                onNewChat: () {
                  _closeDrawer();
                  // Handle new chat
                },
                onHistory: () {
                  _closeDrawer();
                  // Handle history navigation
                },
                onSettings: () {
                  _closeDrawer();
                  // Handle settings navigation
                },
                onClose: _closeDrawer,
              );
            },
          ),
        ],
      ),
    );
  }

  void _onExamplePromptPressed(String prompt) {
    _bloc.sendNewPrompt(prompt, _selecetedModel);
  }
}
