import 'package:flutter/material.dart';

class NewChatPlaceholder extends StatefulWidget {
  const NewChatPlaceholder({
    super.key,
    required this.userName,
    required this.onExamplePromptPress,
  });

  final String userName;
  // Returns a String with the example prompt has selected.
  final void Function(String) onExamplePromptPress;

  @override
  State<NewChatPlaceholder> createState() => _NewChatPlaceholderState();
}

class _NewChatPlaceholderState extends State<NewChatPlaceholder> {
  final exampleQuestions = [
    "How many 'r's are there in 'strawberry'?",
    "What is the meaning of life?",
    "Is the Earth flat?",
    "🤯",
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 0), // reduced top
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Welcome back, ${widget.userName}!',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          const SizedBox(height: 20),
          Column(
            children: List.generate(exampleQuestions.length, (index) {
              return Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      exampleQuestions[index],
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    onTap: () =>
                        _onExamplePromptPressed(exampleQuestions[index]),
                  ),
                  if (index < exampleQuestions.length - 1)
                    const Divider(color: Colors.white10, height: 1),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  void _onExamplePromptPressed(String prompt) {
    widget.onExamplePromptPress(prompt);
  }
}
