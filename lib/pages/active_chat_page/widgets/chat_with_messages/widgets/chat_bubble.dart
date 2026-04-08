import 'package:chatbot_app/constants/styles.dart';
import 'package:chatbot_app/constants/themes.dart';
import 'package:chatbot_app/models/attachment.dart';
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message.attachments.isNotEmpty)
            _AttachmentList(
              attachments: message.attachments,
              foregroundColor: chatTheme.userBubbleTextColor,
              backgroundColor: chatTheme.userBubbleTextColor.withValues(
                alpha: 0.12,
              ),
            ),
          if (message.attachments.isNotEmpty && message.text.isNotEmpty)
            const SizedBox(height: 10),
          if (message.text.isNotEmpty)
            Text(
              message.text,
              style: TextStyle(color: chatTheme.userBubbleTextColor),
              textWidthBasis: TextWidthBasis.longestLine,
            ),
        ],
      ),
    );
  }

  Widget _buildMarkdownBubble(
    BuildContext context,
    ChatThemeExtension chatTheme,
  ) {
    final theme = Theme.of(context);
    final baseStyleSheet = MarkdownStyleSheet.fromTheme(theme);
    final markdownColor = theme.colorScheme.onSurface;
    final paragraphStyle = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.p ?? markdownBaseStyle(context)).copyWith(
        color: markdownColor,
      ),
    );
    final h1Style = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.h1 ?? paragraphStyle).copyWith(color: markdownColor),
    );
    final h2Style = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.h2 ?? paragraphStyle).copyWith(color: markdownColor),
    );
    final h3Style = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.h3 ?? paragraphStyle).copyWith(color: markdownColor),
    );
    final strongStyle = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.strong ?? paragraphStyle).copyWith(color: markdownColor),
    );
    final emStyle = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.em ?? paragraphStyle).copyWith(color: markdownColor),
    );
    final blockquoteStyle = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.blockquote ?? paragraphStyle).copyWith(
        color: markdownColor,
      ),
    );
    final listBulletStyle = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.listBullet ?? paragraphStyle).copyWith(
        color: markdownColor,
      ),
    );
    final tableBodyStyle = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.tableBody ?? paragraphStyle).copyWith(
        color: markdownColor,
      ),
    );
    final tableHeadStyle = accessibilityAwareTextStyle(
      context,
      (baseStyleSheet.tableHead ?? strongStyle).copyWith(color: markdownColor),
    );

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.86,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message.attachments.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _AttachmentList(
                attachments: message.attachments,
                foregroundColor: markdownColor,
                backgroundColor: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.6),
              ),
            ),
          if (message.text.isNotEmpty)
            Markdown(
              data: message.text,
              selectable: true,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              styleSheet: baseStyleSheet.copyWith(
                p: paragraphStyle,
                h1: h1Style,
                h2: h2Style,
                h3: h3Style,
                strong: strongStyle,
                em: emStyle,
                blockquote: blockquoteStyle,
                listBullet: listBulletStyle,
                tableBody: tableBodyStyle,
                tableHead: tableHeadStyle,
                code: paragraphStyle.copyWith(
                  color: chatTheme.markdownCodeTextColor,
                  fontSize: 14,
                  fontFamily: 'monospace',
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
            ),
        ],
      ),
    );
  }
}

class _AttachmentList extends StatelessWidget {
  const _AttachmentList({
    required this.attachments,
    required this.foregroundColor,
    required this.backgroundColor,
  });

  final List<Attachment> attachments;
  final Color foregroundColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final attachment in attachments)
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 220),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Icon(
                      _iconForType(attachment.type),
                      size: 18,
                      color: foregroundColor,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        attachment.filename,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: foregroundColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  IconData _iconForType(FileType type) {
    return switch (type) {
      FileType.image => Icons.image_outlined,
      FileType.pdf => Icons.picture_as_pdf_outlined,
      FileType.audio => Icons.audio_file_outlined,
      FileType.video => Icons.video_file_outlined,
      FileType.other => Icons.insert_drive_file_outlined,
    };
  }
}
