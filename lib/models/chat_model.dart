
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String id;
  final String title;
  final String lastMessage;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int messageCount;
  final bool isDeleted;

  const ChatModel({
    required this.id,
    required this.title,
    required this.lastMessage,
    required this.createdAt,
    required this.updatedAt,
    required this.messageCount,
    this.isDeleted = false,
  });

  factory ChatModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data() ?? {};

    return ChatModel(
      id: snapshot.id,
      title: data['title'] ?? 'New Chat',
      lastMessage: data['lastMessage'] ?? '',
      createdAt: _toDateTime(data['createdAt']),
      updatedAt: _toDateTime(data['updatedAt']),
      messageCount: data['messageCount'] ?? 0,
      isDeleted: data['isDeleted'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'lastMessage': lastMessage,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'messageCount': messageCount,
      'isDeleted': isDeleted,
    };
  }

  static DateTime _toDateTime(dynamic value) {
    if (value is Timestamp) {
      return value.toDate();
    }

    if (value is DateTime) {
      return value;
    }

    return DateTime.now();
  }

  ChatModel copyWith({
    String? title,
    String? lastMessage,
    DateTime? updatedAt,
    int? messageCount,
    bool? isDeleted,
  }) {
    return ChatModel(
      id: id,
      title: title ?? this.title,
      lastMessage: lastMessage ?? this.lastMessage,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      messageCount: messageCount ?? this.messageCount,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }
}
