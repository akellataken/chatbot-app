import 'package:chatbot_app/extensions/datetime_extenstion.dart';
import 'package:chatbot_app/models/user_chat.dart';
import 'package:flutter/material.dart';

class _SearchResult {
  final UserChat chat;
  final String matchText;

  _SearchResult(this.chat, this.matchText);
}

class SearchChatsPage extends StatefulWidget {
  final List<UserChat> chats;
  final ValueChanged<UserChat> onChatSelected;

  const SearchChatsPage({
    super.key,
    required this.chats,
    required this.onChatSelected,
  });

  @override
  State<SearchChatsPage> createState() => _SearchChatsPageState();
}

class _SearchChatsPageState extends State<SearchChatsPage> {
  final TextEditingController _searchController = TextEditingController();
  List<_SearchResult> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _initSearchResults();
    _searchController.addListener(_filterChats);
  }

  void _initSearchResults() {
    _searchResults = widget.chats.map((chat) {
      final lastMessage = chat.messages.isNotEmpty ? chat.messages.last.text : '';
      return _SearchResult(chat, lastMessage);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterChats);
    _searchController.dispose();
    super.dispose();
  }

  void _filterChats() {
    final query = _searchController.text.toLowerCase();
    
    if (query.isEmpty) {
      setState(() {
        _initSearchResults();
      });
      return;
    }

    setState(() {
      final results = <_SearchResult>[];
      for (final chat in widget.chats) {
        if (chat.title.toLowerCase().contains(query)) {
          final lastMessage = chat.messages.isNotEmpty ? chat.messages.last.text : '';
          results.add(_SearchResult(chat, lastMessage));
          continue;
        }
        
        for (final message in chat.messages.reversed) {
          if (message.text.toLowerCase().contains(query)) {
            // Replace newlines with spaces for a single-line snippet preview
            final snippet = message.text.replaceAll('\n', ' ');
            results.add(_SearchResult(chat, snippet));
            break;
          }
        }
      }
      _searchResults = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final query = _searchController.text;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        titleSpacing: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search...',
                hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
                prefixIcon: Icon(Icons.search, color: colorScheme.onSurfaceVariant),
                suffixIcon: query.isNotEmpty 
                    ? IconButton(
                        icon: Icon(Icons.close, color: colorScheme.onSurfaceVariant),
                        onPressed: () {
                          _searchController.clear();
                        },
                      )
                    : null,
                filled: true,
                fillColor: colorScheme.surfaceContainerHighest.withOpacity(0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: colorScheme.outlineVariant, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.5), width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: colorScheme.outline, width: 1),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            const SizedBox(height: 24),
            if (query.isNotEmpty) ...[
              Text(
                '${_searchResults.length} results for “$query”',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
            ],
            Expanded(
              child: _searchResults.isEmpty
                  ? const Center(child: Text('No chats found.'))
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: _searchResults.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 20),
                      itemBuilder: (context, index) {
                        final result = _searchResults[index];
                        final chat = result.chat;
                        return InkWell(
                          onTap: () {
                            widget.onChatSelected(chat);
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      chat.title,
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        color: colorScheme.onSurface,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    chat.createdAt.formatRelativeDate,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              if (result.matchText.isNotEmpty)
                                Text(
                                  result.matchText,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
