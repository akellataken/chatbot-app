import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:chatbot_app/models/attachment.dart';
import 'package:chatbot_app/models/user_chat.dart';
import 'package:chatbot_app/models/chat_message.dart';
import 'package:chatbot_app/models/user_data.dart';

class LocalDatabaseService {
  static final LocalDatabaseService _instance =
      LocalDatabaseService._internal();
  static Database? _database;

  factory LocalDatabaseService() => _instance;

  LocalDatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'chatbot_app.db');

    return await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE chats (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        title TEXT NOT NULL,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        last_used_model TEXT NOT NULL,
        messages TEXT NOT NULL
      )
    ''');
    await db.execute(
      'CREATE INDEX idx_chats_user_updated ON chats(user_id, updated_at DESC)',
    );

    await db.execute('''
      CREATE TABLE user_data (
        id TEXT PRIMARY KEY,
        email TEXT,
        display_name TEXT,
        photo_url TEXT,
        last_login_at INTEGER
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE user_data (
          id TEXT PRIMARY KEY,
          email TEXT,
          display_name TEXT,
          photo_url TEXT,
          last_login_at INTEGER
        )
      ''');
    }
    if (oldVersion < 3) {
      await db.execute(
        "ALTER TABLE chats ADD COLUMN user_id TEXT NOT NULL DEFAULT ''",
      );
      await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_chats_user_updated ON chats(user_id, updated_at DESC)',
      );
    }
  }

  // ============ User Data Methods ============

  Future<void> saveUser(UserData user) async {
    final db = await database;
    await db.delete('user_data');
    final userMap = {
      'id': user.id,
      'email': user.email,
      'display_name': user.displayName,
      'photo_url': user.photoUrl,
      'last_login_at': user.lastLoginAt?.millisecondsSinceEpoch,
    };

    await db.insert(
      'user_data',
      userMap,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<UserData?> getUser() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'user_data',
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return _userFromDb(maps.first);
  }

  Future<void> deleteUser() async {
    final db = await database;
    await db.delete('user_data');
  }

  UserData _userFromDb(Map<String, dynamic> map) {
    return UserData(
      id: map['id'] as String?,
      email: map['email'] as String?,
      displayName: map['display_name'] as String?,
      photoUrl: map['photo_url'] as String?,
      lastLoginAt: map['last_login_at'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['last_login_at'] as int)
          : null,
    );
  }

  // ============ Chat Methods ============

  Future<void> saveChat(String userId, UserChat chat) async {
    final db = await database;
    final chatData = {
      'id': chat.id,
      'user_id': userId,
      'title': chat.title,
      'created_at': chat.createdAt.millisecondsSinceEpoch,
      'updated_at': chat.updatedAt.millisecondsSinceEpoch,
      'last_used_model': chat.lastUsedModel,
      'messages': jsonEncode(chat.messages.map(_messageToJson).toList()),
    };

    await db.insert(
      'chats',
      chatData,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateChatMessages(
    String userId,
    String chatId,
    List<ChatMessage> messages,
  ) async {
    final db = await database;
    final now = DateTime.now().millisecondsSinceEpoch;

    final chat = await db.query(
      'chats',
      where: 'id = ? AND user_id = ?',
      whereArgs: [chatId, userId],
    );

    if (chat.isNotEmpty) {
      final existingChat = _chatFromDb(chat.first);
      final updatedChat = existingChat.copyWith(
        messages: messages,
        updatedAt: DateTime.fromMillisecondsSinceEpoch(now),
      );

      await db.update(
        'chats',
        {
          'messages': jsonEncode(
            updatedChat.messages.map(_messageToJson).toList(),
          ),
          'updated_at': now,
        },
        where: 'id = ? AND user_id = ?',
        whereArgs: [chatId, userId],
      );
    }
  }

  Future<List<UserChat>> getAllChats(String userId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'chats',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'updated_at DESC',
    );

    return maps.map((map) => _chatFromDb(map)).toList();
  }

  Future<UserChat?> getChatById(String userId, String id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'chats',
      where: 'id = ? AND user_id = ?',
      whereArgs: [id, userId],
    );

    if (maps.isEmpty) return null;
    return _chatFromDb(maps.first);
  }

  Future<void> deleteChat(String userId, String id) async {
    final db = await database;
    await db.delete(
      'chats',
      where: 'id = ? AND user_id = ?',
      whereArgs: [id, userId],
    );
  }

  Future<void> deleteAllChats(String userId) async {
    final db = await database;
    await db.delete(
      'chats',
      where: 'user_id = ?',
      whereArgs: [userId],
    );
  }

  UserChat _chatFromDb(Map<String, dynamic> map) {
    final List<dynamic> messagesJson = jsonDecode(map['messages'] as String);
    final messages = messagesJson
        .map((json) => _messageFromJson(Map<String, dynamic>.from(json as Map)))
        .toList();

    return UserChat(
      id: map['id'] as String,
      title: map['title'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updated_at'] as int),
      lastUsedModel: map['last_used_model'] as String,
      messages: messages,
    );
  }

  Map<String, dynamic> _messageToJson(ChatMessage message) {
    return {
      'id': message.id,
      'text': message.text,
      'isComplete': message.isComplete,
      'isUserMessage': message.isUserMessage,
      'attachments': message.attachments
          .map(
            (attachment) => {
              'filename': attachment.filename,
              'type': attachment.type.name,
              'filePath': attachment.filePath,
            },
          )
          .toList(),
    };
  }

  ChatMessage _messageFromJson(Map<String, dynamic> json) {
    final attachmentsJson = (json['attachments'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>();
    return ChatMessage(
      id: json['id'] as String,
      text: json['text'] as String,
      isComplete: json['isComplete'] as bool,
      isUserMessage: json['isUserMessage'] as bool,
      attachments: attachmentsJson
          .map(
            (attachment) => Attachment(
              filename: attachment['filename'] as String,
              type: FileType.values.byName(attachment['type'] as String),
              filePath: attachment['filePath'] as String,
            ),
          )
          .toList(),
    );
  }
}
