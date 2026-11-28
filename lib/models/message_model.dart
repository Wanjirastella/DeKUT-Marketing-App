
import 'package:cloud_firestore/cloud_firestore.dart';

enum MessageSender {
  user,
  assistant,
}

enum MessageFeedback {
  helpful,
  notHelpful,
}

class MessageModel {
  final String id;
  final MessageSender sender;
  final String text;
  final DateTime timestamp;
  final MessageFeedback? feedback;

  const MessageModel({
    required this.id,
    required this.sender,
    required this.text,
    required this.timestamp,
    this.feedback,
  });

  factory MessageModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data() ?? {};

    return MessageModel(
      id: snapshot.id,
      sender: data['sender'] == 'assistant'
          ? MessageSender.assistant
          : MessageSender.user,
      text: data['text'] ?? '',
      timestamp: data['timestamp'] is Timestamp
          ? (data['timestamp'] as Timestamp).toDate()
          : DateTime.now(),
      feedback: _parseFeedback(data['feedback']),
    );
  }

  static MessageFeedback? _parseFeedback(dynamic value) {
    switch (value) {
      case 'helpful':
        return MessageFeedback.helpful;
      case 'not_helpful':
        return MessageFeedback.notHelpful;
      default:
        return null;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'sender': sender == MessageSender.user
          ? 'user'
          : 'assistant',
      'text': text,
      'timestamp': Timestamp.fromDate(timestamp),
      if (feedback != null)
        'feedback': feedback == MessageFeedback.helpful
            ? 'helpful'
            : 'not_helpful',
    };
  }

  MessageModel copyWith({
    MessageFeedback? feedback,
  }) {
    return MessageModel(
      id: id,
      sender: sender,
      text: text,
      timestamp: timestamp,
      feedback: feedback ?? this.feedback,
    );
  }
}
