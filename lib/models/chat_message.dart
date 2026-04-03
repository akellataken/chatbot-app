import 'package:chatbot_app/models/attachment.dart';
import 'package:equatable/equatable.dart';

class ChatMessage extends Equatable {
  final String id;
  final String text;
  final bool isComplete;
  final bool isUserMessage;
  final List<Attachment> attachments;
  
  const ChatMessage({
    required this.id,
    required this.text,
    required this.isUserMessage,
    this.isComplete = true,
    this.attachments = const [],
  });

  ChatMessage copyWith({
    String? id,
    String? text,
    bool? isComplete,
    bool? isUserMessage,
    List<Attachment>? attachments,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      isComplete: isComplete ?? this.isComplete,
      isUserMessage: isUserMessage ?? this.isUserMessage,
      attachments: attachments ?? this.attachments,
    );
  }

  @override
  List<Object?> get props => [id, text, isComplete, isUserMessage, attachments];
}
