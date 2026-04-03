import 'package:equatable/equatable.dart';

class UserChat extends Equatable {
  final String id;
  final String title;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String lastUsedModel;

  const UserChat({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    required this.lastUsedModel,
  });

  @override
  List<Object?> get props => [id, title, createdAt, updatedAt, lastUsedModel];

  UserChat copyWith({
    String? id,
    String? title,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? lastUsedModel,
  }) {
    return UserChat(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastUsedModel: lastUsedModel ?? this.lastUsedModel,
    );
  }
}
