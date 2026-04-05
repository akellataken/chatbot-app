import 'dart:math' as math;

import 'package:chatbot_app/pages/auth_page/bloc/auth_page_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_in_button/sign_in_button.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(-0.6, -0.5),
            radius: 1.2,
            colors: [
              colorScheme.primaryContainer.withValues(alpha: .9),
              colorScheme.surface,
              colorScheme.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: BlocConsumer<AuthPageCubit, AuthPageState>(
            listener: (context, state) {
              if (state.status == AuthStatus.success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Signed in successfully')),
                );
              }
              if (state.status == AuthStatus.failure &&
                  state.errorMessage != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.errorMessage!)),
                );
              }
            },
            builder: (context, state) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _AnimatedBrandMark(),
                        const SizedBox(height: 28),
                        Text(
                          'Welcome back',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Sign in with Google to unlock your chats and keep your workspace identity in sync with Firebase.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.45,
                              ),
                        ),
                        const SizedBox(height: 28),
                        SignInButton(
                          Buttons.google,
                          onPressed: () {
                            if (state.status == AuthStatus.loading) {
                              return;
                            }
                            context.read<AuthPageCubit>().signInWithGoogle();
                          },
                          text: state.status == AuthStatus.loading
                              ? 'Connecting...'
                              : 'Continue with Google',
                        ),
                        const SizedBox(height: 16),
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 220),
                          opacity: state.status == AuthStatus.loading ? 1 : 0,
                          child: const _LoadingHint(),
                        ),
                        const SizedBox(height: 18),
                        if (state.status == AuthStatus.failure &&
                            state.errorMessage != null)
                          Text(
                            state.errorMessage!,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: colorScheme.error,
                                ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AnimatedBrandMark extends StatefulWidget {
  const _AnimatedBrandMark();

  @override
  State<_AnimatedBrandMark> createState() => _AnimatedBrandMarkState();
}

class _AnimatedBrandMarkState extends State<_AnimatedBrandMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final angle = _controller.value * math.pi * 2;
        return Transform.rotate(angle: angle * 0.06, child: child);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.secondary],
              ),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: .35),
                  blurRadius: 32,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              color: colorScheme.onPrimary,
              size: 40,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Chatbot',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontSize: 32,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingHint extends StatelessWidget {
  const _LoadingHint();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(
            strokeWidth: 2.2,
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'Please complete Google sign-in in the browser or popup.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
