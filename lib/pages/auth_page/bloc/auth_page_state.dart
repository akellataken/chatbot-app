part of 'auth_page_cubit.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthPageState extends Equatable {
  const AuthPageState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.userEmail,
    this.userName,
    this.photoUrl,
  });

  final AuthStatus status;
  final String? errorMessage;
  final String? userEmail;
  final String? userName;
  final String? photoUrl;

  AuthPageState copyWith({
    AuthStatus? status,
    String? errorMessage,
    String? userEmail,
    String? userName,
    String? photoUrl,
    bool clearErrorMessage = false,
  }) {
    return AuthPageState(
      status: status ?? this.status,
      errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
      userEmail: userEmail ?? this.userEmail,
      userName: userName ?? this.userName,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    userEmail,
    userName,
    photoUrl,
  ];
}
