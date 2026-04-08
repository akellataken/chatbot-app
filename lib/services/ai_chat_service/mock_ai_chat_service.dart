import 'dart:async';

import 'package:chatbot_app/models/attachment.dart';
import 'package:chatbot_app/services/ai_chat_service/ai_chat_service.dart';

class MockAiChatService implements AiChatService {
  @override
  Stream<String> getResponse({
    required String prompt,
    required String model,
    List<Attachment> attachments = const [],
  }) {
    final controller = StreamController<String>();

    Future<void>.delayed(const Duration(milliseconds: 250), () async {
      final response = _buildResponse(
        prompt: prompt,
        model: model,
        attachments: attachments,
      );
      final chunks = RegExp(r'\S+|\s+').allMatches(response).map((
        match,
      ) => match.group(0)!).toList();
      var index = 0;

      final timer = Timer.periodic(const Duration(milliseconds: 24), (timer) {
        if (index >= chunks.length) {
          timer.cancel();
          if (!controller.isClosed) {
            controller.close();
          }
          return;
        }

        if (!controller.isClosed) {
          controller.add(chunks[index]);
        }
        index++;
      });

      controller.onCancel = () {
        timer.cancel();
        if (!controller.isClosed) {
          controller.close();
        }
      };
    }).catchError((error, _) {
      if (!controller.isClosed) {
        controller.addError(error);
        controller.close();
      }
    });

    return controller.stream;
  }

  String _buildResponse({
    required String prompt,
    required String model,
    required List<Attachment> attachments,
  }) {
    final normalizedPrompt = prompt.trim();
    final hasPrompt = normalizedPrompt.isNotEmpty;
    final attachmentSummary = attachments.isEmpty
        ? 'No attachments were supplied.'
        : 'Attachments: ${attachments.map((file) => file.filename).join(', ')}.';

    final userIntent = hasPrompt
        ? normalizedPrompt
        : 'Please review the attached files and summarize anything important.';

    return '''
## Mock response from `$model`.

I received your request:
> $userIntent

$attachmentSummary

Here is a code block
```swift
let user = "Maria"
user.trim()
print("Current user is \\(user)")
```

This app is currently using the mock AI implementation, so the response is deterministic. It is suitable for UI, persistence, and streaming validation, including attachment-aware chat flows.
''';
  }
}
