import 'dart:ui';
import 'package:chatbot_app/constants/themes.dart';
import 'package:chatbot_app/extensions/datetime_extenstion.dart';
import 'package:chatbot_app/models/plans_enum.dart';
import 'package:chatbot_app/models/user_chat.dart';
import 'package:chatbot_app/pages/app_drawer/widgets/drawer_new_chat_button.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String userName;
  final Plans userPlan;
  final VoidCallback onNewChat;
  final VoidCallback onSearch;
  final VoidCallback onSettings;
  final ValueChanged<UserChat> onChatSelected;
  final List<UserChat> chats;

  const AppDrawer({
    super.key,
    required this.userName,
    required this.userPlan,
    required this.onNewChat,
    required this.onSearch,
    required this.onSettings,
    required this.onChatSelected,
    required this.chats,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final chatTheme = Theme.of(context).extension<ChatThemeExtension>()!;

    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      width: MediaQuery.of(context).size.width * 0.90,
      child: ClipRRect(
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(20)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: chatTheme.drawerSurfaceColor,
              border: Border(
                top: BorderSide(color: colorScheme.outlineVariant, width: 2),
                right: BorderSide(color: colorScheme.outlineVariant, width: 2),
                bottom: BorderSide(color: colorScheme.outlineVariant, width: 2),
              ),
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  _buildMenuItems(context),
                  Expanded(child: _buildMenuHistoryItems(context)),
                  _buildFooter(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
              OutlinedButton.icon(
                icon: const Icon(Icons.search),
                label: const Text('Search in chats'),
                onPressed: onSearch,
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(width: 16),
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.smart_toy_outlined,
                color: colorScheme.onPrimary,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            Text('ChatBot', style: theme.textTheme.headlineSmall),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: DrawerNewChatButton(onTap: onNewChat),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final chatTheme = theme.extension<ChatThemeExtension>()!;

    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: chatTheme.markdownBlockquoteBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: colorScheme.primary,
            child: Icon(Icons.person, color: colorScheme.onPrimary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(userName, style: theme.textTheme.labelMedium),
                Text(userPlan.displayName, style: theme.textTheme.labelSmall),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
        ],
      ),
    );
  }

  Widget _buildMenuHistoryItems(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Text('Recent', style: theme.textTheme.titleLarge),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) => _buildChatListItem(context, chats[index]) ,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildChatListItem(BuildContext context, UserChat chat) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return InkWell(
      onTap: () => onChatSelected(chat),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                chat.title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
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
  }
}