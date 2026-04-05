import 'package:chatbot_app/app_routes.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.surface,
              colorScheme.surfaceContainerHighest.withValues(alpha: .92),
              colorScheme.primaryContainer.withValues(alpha: .55),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _BrandMark(colorScheme: colorScheme),
                    const SizedBox(height: 32),
                    Text(
                      'Sign in with your workspace account',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'This is a lightweight mock SSO screen for the prototype. Press continue to enter the chat experience.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 32),
                    _SsoButton(
                      icon: Icons.account_circle_outlined,
                      label: 'Continue with Google',
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed(
                          AppRoutes.chat,
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _SsoButton(
                      icon: Icons.business_outlined,
                      label: 'Continue with Microsoft',
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed(
                          AppRoutes.chat,
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'No real authentication happens here yet.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  final ColorScheme colorScheme;

  const _BrandMark({required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [colorScheme.primary, colorScheme.secondary],
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: .25),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Icon(
            Icons.chat_bubble_outline_rounded,
            color: colorScheme.onPrimary,
            size: 36,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Chatbot',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: 30,
          ),
        ),
      ],
    );
  }
}

class _SsoButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _SsoButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FilledButton.tonal(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: colorScheme.onSecondaryContainer),
          const SizedBox(width: 12),
          Text(label),
        ],
      ),
    );
  }
}
