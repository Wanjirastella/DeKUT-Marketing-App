
import 'package:flutter/material.dart';

import '../services/chat_service.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatTestScreen extends StatefulWidget {
  const ChatTestScreen({super.key});

  @override
  State<ChatTestScreen> createState() => _ChatTestScreenState();
}

class _ChatTestScreenState extends State<ChatTestScreen> {
  final ChatService _chatService = ChatService();

  String? _selectedConversationId;
  bool _isTesting = false;

  static const Color primaryGreen = Color(0xFF006837);
  static const Color accentGold = Color(0xFFFFB800);

  Future<void> _runFirestoreTest() async {
    if (_isTesting) return;

    setState(() {
      _isTesting = true;
    });

    try {
      // 1. Create a conversation.
      final conversationId =
          await _chatService.createConversation(
        title: 'DeKUT AI Firestore Test',
      );

      // 2. Save a sample user message.
      await _chatService.addMessage(
        conversationId: conversationId,
        sender: MessageSender.user,
        text: 'Hello DeKUT AI! Can you tell me about BSc IT?',
      );

      // 3. Save a sample AI response.
      await _chatService.addMessage(
        conversationId: conversationId,
        sender: MessageSender.assistant,
        text:
            'Hello! BSc Information Technology at DeKUT '
            'covers computing, programming, networking '
            'and other IT-related fields.',
      );

      if (!mounted) return;

      setState(() {
        _selectedConversationId = conversationId;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Success! Conversation and messages saved to Firestore.',
          ),
          backgroundColor: primaryGreen,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Firestore test failed: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 6),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isTesting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firestore Chat Test'),
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.cloud_done_rounded,
              size: 55,
              color: primaryGreen,
            ),

            const SizedBox(height: 16),

            const Text(
              'Test DeKUT AI Database',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'This temporary screen checks whether '
              'your app can create conversations, save '
              'messages and retrieve chat history.',
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed:
                    _isTesting ? null : _runFirestoreTest,
                icon: _isTesting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.play_arrow_rounded),
                label: Text(
                  _isTesting
                      ? 'Testing...'
                      : 'Run Firestore Test',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentGold,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Saved Conversations',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: StreamBuilder<List<ChatModel>>(
                stream: _chatService.getConversations(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Unable to retrieve chats:\n${snapshot.error}',
                      ),
                    );
                  }

                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final conversations =
                      snapshot.data ?? [];

                  if (conversations.isEmpty) {
                    return const Center(
                      child: Text(
                        'No conversations found yet.',
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: conversations.length,
                    itemBuilder: (context, index) {
                      final chat = conversations[index];

                      return Card(
                        child: ListTile(
                          leading: const Icon(
                            Icons.chat_bubble_outline,
                            color: primaryGreen,
                          ),
                          title: Text(chat.title),
                          subtitle: Text(
                            chat.lastMessage.isEmpty
                                ? 'No messages'
                                : chat.lastMessage,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Text(
                            '${chat.messageCount} messages',
                          ),
                          selected:
                              _selectedConversationId == chat.id,
                          onTap: () {
                            setState(() {
                              _selectedConversationId = chat.id;
                            });
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            if (_selectedConversationId != null) ...[
              const Divider(),

              const Text(
                'Conversation Messages',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 8),

              SizedBox(
                height: 190,
                child: StreamBuilder<List<MessageModel>>(
                  stream: _chatService.getMessages(
                    _selectedConversationId!,
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Text(
                        'Message retrieval failed: ${snapshot.error}',
                      );
                    }

                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    final messages = snapshot.data!;

                    return ListView.builder(
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final message = messages[index];

                        final isUser =
                            message.sender == MessageSender.user;

                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                              vertical: 4,
                            ),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? primaryGreen.withValues(alpha: 0.12)
                                  : Colors.grey.withValues(alpha: 0.15),
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${isUser ? "You" : "DeKUT AI"}: '
                              '${message.text}',
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
