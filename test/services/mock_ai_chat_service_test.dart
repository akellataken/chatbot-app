import 'package:chatbot_app/models/attachment.dart';
import 'package:chatbot_app/services/ai_chat_service/mock_ai_chat_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MockAiChatService', () {
    test('includes model, prompt, and attachment names in streamed response', () async {
      final service = MockAiChatService();

      final response = await service
          .getResponse(
            prompt: 'Summarize this file',
            model: 'openai/gpt-5.4',
            attachments: const [
              Attachment(
                filename: 'invoice.pdf',
                type: FileType.pdf,
                filePath: '/tmp/invoice.pdf',
              ),
            ],
          )
          .join();

      expect(response, contains('openai/gpt-5.4'));
      expect(response, contains('Summarize this file'));
      expect(response, contains('invoice.pdf'));
    });
  });
}
