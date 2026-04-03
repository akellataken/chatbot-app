import 'package:chatbot_app/constants/styles.dart';
import 'package:chatbot_app/constants/themes.dart';
import 'package:chatbot_app/models/chat_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class ChatMessageWidget extends StatelessWidget {
  const ChatMessageWidget({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final chatTheme = Theme.of(context).extension<ChatThemeExtension>()!;

    return Align(
      alignment: message.isUserMessage
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: message.isUserMessage
          ? _buildUserBubble(context, chatTheme)
          : _buildMarkdownBubble(context, chatTheme),
    );
  }

  Widget _buildUserBubble(BuildContext context, ChatThemeExtension chatTheme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
      decoration: BoxDecoration(
        color: chatTheme.userBubbleColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        message.text,
        style: TextStyle(color: chatTheme.userBubbleTextColor),
        textWidthBasis: TextWidthBasis.longestLine,
      ),
    );
  }

  Widget _buildMarkdownBubble(
    BuildContext context,
    ChatThemeExtension chatTheme,
  ) {
    final baseStyle = markdownBaseStyle(context);

    return Markdown(
      data: message.text,
      selectable: true,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      styleSheet: MarkdownStyleSheet(
        p: baseStyle,
        h1: baseStyle.copyWith(fontSize: 28, fontWeight: FontWeight.bold),
        h2: baseStyle.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
        h3: baseStyle.copyWith(fontSize: 20, fontWeight: FontWeight.bold),
        strong: baseStyle.copyWith(fontWeight: FontWeight.bold),
        em: baseStyle.copyWith(fontStyle: FontStyle.italic),
        code: baseStyle.copyWith(
          color: chatTheme.markdownCodeTextColor,
          fontSize: 14,
        ),
        codeblockDecoration: BoxDecoration(
          color: chatTheme.markdownCodeBackground,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: chatTheme.markdownCodeBorderColor),
        ),
        codeblockPadding: const EdgeInsets.all(12),
        blockquoteDecoration: BoxDecoration(
          color: chatTheme.markdownBlockquoteBackground,
          border: Border(
            left: BorderSide(
              color: chatTheme.markdownBlockquoteAccent,
              width: 4,
            ),
          ),
        ),
        blockquotePadding: const EdgeInsets.only(
          left: 16,
          top: 8,
          bottom: 8,
        ),
      ),
    );
  }
}
