import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:chatbot_app/services/auth_service/auth_service.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_page_state.dart';

class AuthPageCubit extends Cubit<AuthPageState> {
  AuthPageCubit({AuthService? authService})
    : _authService = authService ?? AuthService(),
      super(const AuthPageState());

  final AuthService _authService;

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(status: AuthStatus.loading, clearErrorMessage: true));

    try {
      final credential = await _authService.signInWithGoogle();
      final user = credential.user;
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
    await _authService.signOut();
    emit(const AuthPageState());
  }
}
