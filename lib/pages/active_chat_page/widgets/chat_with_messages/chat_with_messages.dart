import 'package:chatbot_app/models/chat_message.dart';
import 'package:chatbot_app/pages/active_chat_page/widgets/chat_with_messages/widgets/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class ChatWithMessages extends StatefulWidget {
  const ChatWithMessages({super.key, required this.messages});

  final List<ChatMessage> messages;

  @override
  State<ChatWithMessages> createState() => _ChatWithMessagesState();
}

class _ChatWithMessagesState extends State<ChatWithMessages> {
  final _scrollController = ScrollController();
  final _showScrollButton = ValueNotifier<bool>(false);
  bool _isGenerating = false;
  Timer? _generationDebounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(ChatWithMessages oldWidget) {
    super.didUpdateWidget(oldWidget);

    final newMsg = widget.messages.lastOrNull;
    final oldMsg = oldWidget.messages.lastOrNull;
    final isStreaming = newMsg?.id == oldMsg?.id && newMsg?.text != oldMsg?.text;

    if (isStreaming) {
      _isGenerating = true;
      _showScrollButton.value = false;
      _jumpToBottom();
      _onGeneratingTick();
      return;
    }

    _isGenerating = false;
    _isAtBottom() ? _scrollToBottom() : _showScrollButton.value = true;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _showScrollButton.dispose();
    _generationDebounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        ListView.builder(
          controller: _scrollController,
          itemCount: widget.messages.length,
          itemBuilder: (_, i) {
            final msg = widget.messages[i];
            final bubble =
                ChatMessageWidget(key: ValueKey(msg.id), message: msg);
            return i == widget.messages.length - 1
                ? bubble
                : RepaintBoundary(child: bubble);
          },
        ),
        ValueListenableBuilder<bool>(
          valueListenable: _showScrollButton,
          builder: (context, show, _) => Visibility(
            visible: show,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 30, right: 30),
              child: IconButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    colorScheme.primary.withValues(alpha: 0.8),
                  ),
                ),
                onPressed: _scrollToBottom,
                icon: Icon(
                  Icons.arrow_downward,
                  size: 30,
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _onScroll() {
    if (_isGenerating) return;
    _showScrollButton.value = !_isAtBottom();
  }

  bool _isAtBottom() {
    if (!_scrollController.hasClients) return false;
    final pos = _scrollController.position;
    return pos.pixels >= pos.maxScrollExtent - 8.0;
  }

  void _jumpToBottom() {
    if (!_scrollController.hasClients) return;
    _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
  }

  void _scrollToBottom() {
    if (!_scrollController.hasClients) return;
    _showScrollButton.value = false;
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _onGeneratingTick() {
    _generationDebounce?.cancel();
    _generationDebounce = Timer(const Duration(milliseconds: 500), () {
      _isGenerating = false;
    });
  }
}