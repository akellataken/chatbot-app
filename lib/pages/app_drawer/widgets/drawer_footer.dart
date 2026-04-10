import 'package:chatbot_app/models/enums/plans.dart';
import 'package:flutter/material.dart';

class DrawerFooter extends StatefulWidget {
  final String userName;
  final Plans userPlan;
  final VoidCallback onUpgradePlanPressed;

  const DrawerFooter({
    super.key,
    required this.userName,
    required this.userPlan,
    required this.onUpgradePlanPressed,
  });

  @override
  State<DrawerFooter> createState() => _DrawerFooterState();
}

class _DrawerFooterState extends State<DrawerFooter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;
  bool _isMenuOpen = false;

  static const _menuItems = [
    _FooterMenuItem(icon: Icons.person_outline, label: 'Profile'),
    _FooterMenuItem(icon: Icons.settings_outlined, label: 'Settings'),
    _FooterMenuItem(
      icon: Icons.workspace_premium_outlined,
      label: 'Upgrade Plan',
    ),
    _FooterMenuItem(icon: Icons.help_outline, label: 'Help'),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      reverseCurve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isMenuOpen = !_isMenuOpen;
      if (_isMenuOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [_buildSlidingMenu(context), _buildFooterTile(context)],
    );
  }

  Widget _buildSlidingMenu(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SizeTransition(
      sizeFactor: _slideAnimation,
      axisAlignment: 1.0, // Grows upward from the bottom
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: .6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: .4),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(_menuItems.length, (index) {
                final item = _menuItems[index];
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildMenuItem(
                      context,
                      icon: item.icon,
                      label: item.label,
                      onTap: () {
                        if (item.label == 'Upgrade Plan') {
                          widget.onUpgradePlanPressed();
                        }
                      },
                    ),
                    if (index < _menuItems.length - 1)
                      Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: colorScheme.outlineVariant.withValues(alpha: .3),
                      ),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: 14),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterTile(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Stack(
        children: [
          _buildFooterPromoBadge(context),
          _buildFooterWidget(context),
        ],
      ),
    );
  }

  Widget _buildFooterWidget(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: _toggleMenu,
      child: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.outline,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary,
              spreadRadius: 1,
              blurRadius: 1,
            ),
          ],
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.userName, style: theme.textTheme.labelMedium),
                  const SizedBox(height: 2),
                  Text(
                    widget.userPlan.displayName,
                    style: theme.textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _slideAnimation.value * 3.14159,
                  child: child,
                );
              },
              child: Icon(
                Icons.keyboard_arrow_up,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterPromoBadge(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 19),
      child: Container(
        height: 32,
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.only(top: 5),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colorScheme.primary.withValues(alpha: .95),
              colorScheme.secondary.withValues(alpha: .92),
              colorScheme.primaryContainer.withValues(alpha: .9),
            ],
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withValues(alpha: .18),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          'First time offer!',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
      ),
    );
  }
}

class _FooterMenuItem {
  final IconData icon;
  final String label;

  const _FooterMenuItem({required this.icon, required this.label});
}
