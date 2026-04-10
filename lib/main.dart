import 'package:chatbot_app/app_routes.dart';
import 'package:chatbot_app/constants/themes.dart';
import 'package:chatbot_app/pages/auth_page/bloc/auth_page_cubit.dart';
import 'package:chatbot_app/pages/paywall_page/paywall_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:chatbot_app/pages/auth_page/auth_page.dart';
import 'package:chatbot_app/pages/active_chat_page/active_chat_page.dart';
import 'package:chatbot_app/pages/active_chat_page/bloc/active_chat_page_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatbot',
      theme: darkTheme,
      routes: {
        AppRoutes.chat: (_) => BlocProvider(
          create: (_) => ActiveChatPageCubit(
            currentUserId: FirebaseAuth.instance.currentUser?.uid ?? '',
          ),
          child: const ActiveChatPage(),
        ),
        AppRoutes.paywall: (_) => const PaywallPage(),
      },
      home: BlocProvider(
        create: (_) => AuthPageCubit(),
        child: const _AuthGate(),
      ),
    );
  }
}

class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _SplashScreen();
        }

        final user = snapshot.data;
        if (user == null) {
          return const AuthPage();
        }

        return BlocProvider(
          create: (_) => ActiveChatPageCubit(
            currentUserId: user.uid,
            initialUserName: user.displayName,
          ),
          child: const ActiveChatPage(),
        );
      },
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 56,
              height: 56,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Preparing your session...',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
