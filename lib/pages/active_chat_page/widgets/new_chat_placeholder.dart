import 'package:flutter/material.dart';

class NewChatPlaceholder extends StatelessWidget {
  const NewChatPlaceholder({
    super.key,
    required this.userName,
    required this.onExamplePromptPress,
  });

  final String userName;
  // Returns a String with the example prompt has selected.
  final void Function(String) onExamplePromptPress;

  final exampleQuestions = const [
    "How many 'r's are there in 'strawberry'?",
    "What is the meaning of life?",
    "Is the Earth flat?",
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Welcome back, $userName!',
            style: theme.textTheme.headlineSmall,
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
                      style: theme.textTheme.bodyMedium,
                    ),
                    onTap: () =>
                        _onExamplePromptPressed(exampleQuestions[index]),
                  ),
                  if (index < exampleQuestions.length - 1)
                    Divider(
                      color: theme.dividerTheme.color,
                      height: 1,
                    ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  void _onExamplePromptPressed(String prompt) {
    onExamplePromptPress(prompt);
  }
}
