import 'package:flutter/material.dart';

class ChatSearchHeader extends StatelessWidget {
  const ChatSearchHeader({
    super.key,
    required this.searchController,
    required this.onClose,
    required this.onNext,
    required this.onPrevious,
    required this.matchCount,
    required this.currentMatchIndex,
    required this.onSearchChanged,
  });

  final TextEditingController searchController;
  final VoidCallback onClose;
  final VoidCallback onNext;
  final VoidCallback onPrevious;
  final int matchCount;
  final int currentMatchIndex;
  final ValueChanged<String> onSearchChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.0,
      child: Row(
        children: [
          IconButton(onPressed: onClose, icon: const Icon(Icons.arrow_back)),
          Expanded(
            child: Center(
              child: TextField(
                controller: searchController,
                onChanged: onSearchChanged,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Search in chat...',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  suffixIcon: matchCount > 0
                      ? Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(
                            '${currentMatchIndex + 1}/$matchCount',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Theme.of(context).hintColor),
                          ),
                        )
                      : null,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: matchCount > 0 ? onPrevious : null,
            icon: const Icon(Icons.keyboard_arrow_up),
          ),
          IconButton(
            onPressed: matchCount > 0 ? onNext : null,
            icon: const Icon(Icons.keyboard_arrow_down),
          ),
        ],
      ),
    );
  }
}
