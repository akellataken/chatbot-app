import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:chatbot_app/models/user_data.dart';
import 'package:chatbot_app/services/auth_service/auth_service.dart';
import 'package:chatbot_app/services/local_db_service/local_database_service.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_page_state.dart';

class AuthPageCubit extends Cubit<AuthPageState> {
  final AuthService _authService;
  final LocalDatabaseService _localDbService;

  AuthPageCubit({
    AuthService? authService,
    LocalDatabaseService? localDbService,
  })  : _authService = authService ?? AuthService(),
        _localDbService = localDbService ?? LocalDatabaseService(),
        super(const AuthPageState());

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(status: AuthStatus.loading, clearErrorMessage: true));

    try {
      final credential = await _authService.signInWithGoogle();
      final user = credential.user;

      // Save user data to local database for offline access
      if (user != null) {
        final userData = UserData(
          id: user.uid,
          email: user.email,
          displayName: user.displayName,
          photoUrl: user.photoURL,
          lastLoginAt: DateTime.now(),
        );
        await _localDbService.saveUser(userData);
      }

      emit(
        state.copyWith(
          status: AuthStatus.success,
          userEmail: user?.email,
          userName: user?.displayName,
          photoUrl: user?.photoURL,
          clearErrorMessage: true,
        ),
      );
    } on AuthCancelledException {
      emit(state.copyWith(status: AuthStatus.initial, clearErrorMessage: true));
    } on FirebaseAuthException catch (error) {
      log('FirebaseAuthException: $error', name: 'AuthPageCubit');
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: error.message ?? error.code,
        ),
      );
    } catch (error) {
      log('Auth error: $error', name: 'AuthPageCubit');
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> signOut() async {
    final userId = _authService.currentUser?.uid;
    await _authService.signOut();
    if (userId != null) {
      await _localDbService.deleteAllChats(userId);
    }
    await _localDbService.deleteUser();
    emit(const AuthPageState());
  }
}
