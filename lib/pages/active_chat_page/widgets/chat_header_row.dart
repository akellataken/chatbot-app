import 'package:chatbot_app/extensions/string_extension.dart';
import 'package:flutter/material.dart';

class ChatHeaderRow extends StatelessWidget {
  const ChatHeaderRow({super.key, required this.title, this.onMenuPressed});

  final String title;
  final VoidCallback? onMenuPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.0,
      child: Row(
        children: [
          IconButton(onPressed: onMenuPressed, icon: const Icon(Icons.menu)),
          Expanded(
            child: Center(
              child: Text(
                title.truncate(28),
                style: Theme.of(context).textTheme.titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
        ],
      ),
    );
  }
}
