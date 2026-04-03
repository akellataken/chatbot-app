import 'package:chatbot_app/models/chat_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class ChatMessageWidget extends StatelessWidget {
  const ChatMessageWidget({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isUserMessage
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: message.isUserMessage
          ? Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.purpleAccent.withValues(alpha: .8),
                borderRadius: BorderRadius.circular(18),
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.75,
                ),
                child: Text(
                  message.text,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            )
          : Markdown(
              data: message.text,
              selectable: true,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              styleSheet: MarkdownStyleSheet(
                p: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Arial',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                ),
                h1: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Arial',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                ),
                h2: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Arial',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                ),
                h3: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Arial',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                ),
                strong: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Arial',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                ),
                em: const TextStyle(
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                  fontFamily: 'Arial',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                ),
                code: const TextStyle(
                  color: Colors.amberAccent,
                  fontSize: 14,
                  fontFamily: 'Arial',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                ),
                codeblockDecoration: BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white24),
                ),
                codeblockPadding: const EdgeInsets.all(12),
                blockquoteDecoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  border: Border(
                    left: BorderSide(color: Colors.purpleAccent, width: 4),
                  ),
                ),
                blockquotePadding: const EdgeInsets.only(
                  left: 16,
                  top: 8,
                  bottom: 8,
                ),
              ),
            ),
    );
  }
}
