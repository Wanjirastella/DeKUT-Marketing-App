
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ==========================================
  // AUTHENTICATION CHECK
  // ==========================================

  Future<String> _getVerifiedUserId() async {
    User? user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please log in to access your chats.');
    }

    await user.reload();
    user = _auth.currentUser;

    if (user == null || !user.emailVerified) {
      throw Exception(
        'Please verify your email before using DeKUT AI.',
      );
    }

    await user.getIdToken(true);

    return user.uid;
  }

  // ==========================================
  // FIRESTORE REFERENCES
  // ==========================================

  CollectionReference<Map<String, dynamic>>
      _conversationCollection(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('conversations');
  }

  CollectionReference<Map<String, dynamic>>
      _messageCollection(
    String userId,
    String conversationId,
  ) {
    return _conversationCollection(userId)
        .doc(conversationId)
        .collection('messages');
  }

  // ==========================================
  // 1. CREATE NEW CONVERSATION
  // ==========================================

  Future<String> createConversation({
    String title = 'New Chat',
  }) async {
    final userId = await _getVerifiedUserId();

    final conversationRef =
        _conversationCollection(userId).doc();

    await conversationRef.set({
      'title': title,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'lastMessage': '',
      'messageCount': 0,
      'isDeleted': false,
    });

    return conversationRef.id;
  }

  // ==========================================
  // 2. SAVE USER OR AI MESSAGE
  // ==========================================

  Future<String> addMessage({
    required String conversationId,
    required MessageSender sender,
    required String text,
  }) async {
    final userId = await _getVerifiedUserId();

    if (text.trim().isEmpty) {
      throw Exception('Message cannot be empty.');
    }

    if (text.length > 20000) {
      throw Exception('Message is too long.');
    }

    final conversationRef =
        _conversationCollection(userId)
            .doc(conversationId);

    final messageRef =
        _messageCollection(userId, conversationId)
            .doc();

    final messageSender =
        sender == MessageSender.user
            ? 'user'
            : 'assistant';

    final preview = text.length > 200
        ? '${text.substring(0, 200)}...'
        : text;

    await _firestore.runTransaction((transaction) async {
      final conversationSnapshot =
          await transaction.get(conversationRef);

      if (!conversationSnapshot.exists) {
        throw Exception('Conversation not found.');
      }

      final conversationData =
          conversationSnapshot.data()!;

      if (conversationData['isDeleted'] == true) {
        throw Exception('This conversation has been deleted.');
      }

      transaction.set(messageRef, {
        'sender': messageSender,
        'text': text,
        'timestamp': FieldValue.serverTimestamp(),
      });

      transaction.update(conversationRef, {
        'lastMessage': preview,
        'updatedAt': FieldValue.serverTimestamp(),
        'messageCount': FieldValue.increment(1),
      });
    });

    return messageRef.id;
  }

  // ==========================================
  // 3. GET ALL CONVERSATIONS
  // ==========================================

  Stream<List<ChatModel>> getConversations() async* {
    final userId = await _getVerifiedUserId();

    yield* _conversationCollection(userId)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ChatModel.fromFirestore(doc))
          .where((chat) => !chat.isDeleted)
          .toList();
    });
  }

  // ==========================================
  // 4. GET MESSAGES IN A CONVERSATION
  // ==========================================

  Stream<List<MessageModel>> getMessages(
    String conversationId,
  ) async* {
    final userId = await _getVerifiedUserId();

    yield* _messageCollection(userId, conversationId)
        .orderBy('timestamp')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => MessageModel.fromFirestore(doc))
          .toList();
    });
  }

  // ==========================================
  // 5. SEARCH CONVERSATIONS
  // ==========================================

  Future<List<ChatModel>> searchConversations(
    String query,
  ) async {
    final userId = await _getVerifiedUserId();

    final snapshot =
        await _conversationCollection(userId)
            .orderBy('updatedAt', descending: true)
            .get();

    final chats = snapshot.docs
        .map((doc) => ChatModel.fromFirestore(doc))
        .where((chat) => !chat.isDeleted)
        .toList();

    if (query.trim().isEmpty) {
      return chats;
    }

    final searchTerm = query.toLowerCase().trim();

    return chats.where((chat) {
      return chat.title.toLowerCase().contains(searchTerm) ||
          chat.lastMessage.toLowerCase().contains(searchTerm);
    }).toList();
  }

  // ==========================================
  // 6. RENAME CONVERSATION
  // ==========================================

  Future<void> renameConversation({
    required String conversationId,
    required String newTitle,
  }) async {
    final userId = await _getVerifiedUserId();

    final title = newTitle.trim();

    if (title.isEmpty || title.length > 150) {
      throw Exception('Please enter a valid conversation title.');
    }

    await _conversationCollection(userId)
        .doc(conversationId)
        .update({
      'title': title,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // ==========================================
  // 7. DELETE CONVERSATION AND MESSAGES
  // ==========================================

  Future<void> deleteConversation(
    String conversationId,
  ) async {
    final userId = await _getVerifiedUserId();

    final conversationRef =
        _conversationCollection(userId)
            .doc(conversationId);

    final messagesRef =
        _messageCollection(userId, conversationId);

    // Delete messages in batches.
    while (true) {
      final snapshot = await messagesRef.limit(450).get();

      if (snapshot.docs.isEmpty) {
        break;
      }

      final batch = _firestore.batch();

      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
    }

    // Delete the conversation after its messages.
    await conversationRef.delete();
  }

  // ==========================================
  // 8. SUBMIT MESSAGE FEEDBACK
  // ==========================================

  Future<void> submitFeedback({
    required String conversationId,
    required String messageId,
    required MessageFeedback feedback,
  }) async {
    final userId = await _getVerifiedUserId();

    final feedbackValue =
        feedback == MessageFeedback.helpful
            ? 'helpful'
            : 'not_helpful';

    await _messageCollection(userId, conversationId)
        .doc(messageId)
        .update({
      'feedback': feedbackValue,
    });
  }
}
