import 'package:equatable/equatable.dart';

class UserData extends Equatable {
  final String? id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final DateTime? lastLoginAt;

  const UserData({
    this.id,
    this.email,
    this.displayName,
    this.photoUrl,
    this.lastLoginAt,
  });

  UserData copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    DateTime? lastLoginAt,
  }) {
    return UserData(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    );
  }

  @override
  List<Object?> get props => [id, email, displayName, photoUrl, lastLoginAt];
}
