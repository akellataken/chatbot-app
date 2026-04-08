import 'package:chatbot_app/models/attachment.dart';

abstract class AiChatService {
  Stream<String> getResponse({
    required String prompt,
    required String model,
    List<Attachment> attachments = const [],
  });
}
