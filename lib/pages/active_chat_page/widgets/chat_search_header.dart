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
            child: TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              autofocus: true,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                filled: true,
                fillColor: Theme.of(
                  context,
                ).colorScheme.surfaceContainerHighest,
                hintText: 'Search in chat...',
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 10.0,
                ),
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide.none,
                ),
                suffixIconConstraints: const BoxConstraints(
                  minHeight: 36,
                  minWidth: 40,
                ),
                suffixIcon: matchCount > 0
                    ? Padding(
                        padding: const EdgeInsets.only(right: 16.0, left: 8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${currentMatchIndex + 1}/$matchCount',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context).hintColor,
                                  ),
                            ),
                          ],
                        ),
                      )
                    : null,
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
