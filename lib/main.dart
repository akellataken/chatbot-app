import 'package:chatbot_app/app_routes.dart';
import 'package:chatbot_app/constants/themes.dart';
import 'package:chatbot_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:chatbot_app/pages/auth_page/auth_page.dart';
import 'package:chatbot_app/pages/active_chat_page/active_chat_page.dart';
import 'package:chatbot_app/pages/active_chat_page/bloc/active_chat_page_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final firebaseOptions = await DefaultFirebaseOptions.tryLoadCurrentPlatform();
  if (firebaseOptions != null) {
    await Firebase.initializeApp(options: firebaseOptions);
  }
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  static const chatRoute = '/chat';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatbot',
      theme: darkTheme,
      routes: {
        AppRoutes.chat: (_) => BlocProvider(
          create: (_) => ActiveChatPageCubit(),
          child: const ActiveChatPage(),
        ),
      },
      home: const AuthPage(),
    );
  }
}
