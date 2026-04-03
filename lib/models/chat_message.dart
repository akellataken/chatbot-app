import 'package:chatbot_app/models/attachment.dart';

class ChatMessage {
  final String id;
  String text;
  bool isComplete = true;
  bool isUserMessage;
  List<Attachment> attachments;
  ChatMessage({
    required this.id,
    required this.text,
    required this.isUserMessage,
    this.isComplete = true,
    this.attachments = const [],
  });
}
