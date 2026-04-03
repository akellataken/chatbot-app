import 'package:chatbot_app/models/ai_models_enum.dart';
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

    return Scaffold(
      resizeToAvoidBottomInset: true,
      drawer: AppDrawer(
        onNewChat: () {
          Navigator.pop(context);
          // TODO: Handle new chat
        },
        onHistory: () {
          Navigator.pop(context);
          // TODO: Handle history navigation
        },
        onSettings: () {
          Navigator.pop(context);
          // TODO: Handle settings navigation
        },
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Builder(
                builder: (context) {
                  return ChatHeaderRow(
                    title: 'Referencing the number of deputees',
                    onMenuPressed: () => Scaffold.of(context).openDrawer(),
                  );
                },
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
              ChatInputBox(
                onInputSent: (prompt, model) =>
                    _bloc.sendNewPrompt(prompt, model),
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
