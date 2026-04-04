import 'package:equatable/equatable.dart';
import 'package:chatbot_app/models/chat_message.dart';

class UserChat extends Equatable {
  final String id;
  final String title;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String lastUsedModel;
  final List<ChatMessage> messages;

  const UserChat({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    required this.lastUsedModel,
    this.messages = const [],
  });

  @override
  List<Object?> get props => [
    id,
    title,
    createdAt,
    updatedAt,
    lastUsedModel,
    messages,
  ];

  UserChat copyWith({
    String? id,
    String? title,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? lastUsedModel,
    List<ChatMessage>? messages,
  }) {
    return UserChat(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastUsedModel: lastUsedModel ?? this.lastUsedModel,
      messages: messages ?? this.messages,
    );
  }
}
