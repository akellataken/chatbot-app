import 'package:chatbot_app/extensions/string_extension.dart';
import 'package:flutter/material.dart';

class ChatHeaderRow extends StatelessWidget {
  const ChatHeaderRow({
    super.key,
    required this.title,
    this.onMenuPressed,
  });

  final String title;
  final VoidCallback? onMenuPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.0,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              title.truncate(28),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),

          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: onMenuPressed,
              icon: const Icon(Icons.menu),
            ),
          ),

          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.search),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
