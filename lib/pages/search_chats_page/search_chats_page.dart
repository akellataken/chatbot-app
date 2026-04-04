import 'package:chatbot_app/extensions/datetime_extenstion.dart';
import 'package:chatbot_app/models/user_chat.dart';
import 'package:flutter/material.dart';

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
  List<UserChat> _filteredChats = [];

  @override
  void initState() {
    super.initState();
    _filteredChats = widget.chats;
    _searchController.addListener(_filterChats);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterChats);
    _searchController.dispose();
    super.dispose();
  }

  void _filterChats() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredChats = widget.chats.where((chat) {
        return chat.title.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Chats'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
        ),
      ),
      body: _filteredChats.isEmpty
          ? const Center(child: Text('No chats found.'))
          : ListView.builder(
              itemCount: _filteredChats.length,
              itemBuilder: (context, index) {
                final chat = _filteredChats[index];
                return InkWell(
                  onTap: () {
                    widget.onChatSelected(chat);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            chat.title,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          chat.createdAt.formatRelativeDate,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
