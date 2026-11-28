import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../data/dekut_knowledge_base.dart';
import '../models/message_model.dart';
import '../services/chat_service.dart';

class AiChatScreen extends StatefulWidget {
  final String conversationId;
  final String conversationTitle;
  final String? initialQuestion;

  const AiChatScreen({
    super.key,
    required this.conversationId,
    this.conversationTitle = 'DeKUT AI',
    this.initialQuestion,
  });

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  static const Color primaryGreen = Color(0xFF006837);
  static const Color darkGreen = Color(0xFF004D25);

  static const String workerUrl =
      'https://dekut-marketing-backend.wanjirastella90.workers.dev/';

  final ChatService _chatService = ChatService();

  final TextEditingController _messageController =
      TextEditingController();

  final ScrollController _scrollController =
      ScrollController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _sendInitialQuestion();
  }

  @override
  void didUpdateWidget(covariant AiChatScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.conversationId != widget.conversationId ||
        oldWidget.initialQuestion != widget.initialQuestion) {
      _sendInitialQuestion();
    }
  }

  void _sendInitialQuestion() {
    if (widget.initialQuestion != null &&
        widget.initialQuestion!.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _sendMessage(widget.initialQuestion);
        }
      });
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _sendMessage([String? suggestedQuestion]) async {
    final text =
        (suggestedQuestion ?? _messageController.text).trim();

    if (text.isEmpty || _isLoading) return;

    setState(() {
      _isLoading = true;
      _messageController.clear();
    });

    bool userMessageSaved = false;

    try {
      // 1. Verify existing Firebase user.
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception('Please sign in to use DeKUT AI.');
      }

      // 2. Obtain Firebase ID token.
      final idToken = await user.getIdToken();

      if (idToken == null || idToken.isEmpty) {
        throw Exception('Unable to authenticate your session.');
      }

      // 3. Save user message to Firestore.
      await _chatService.addMessage(
        conversationId: widget.conversationId,
        sender: MessageSender.user,
        text: text,
      );

      userMessageSaved = true;

      if (!mounted) return;

      _scrollToBottom();

      // 4. Retrieve conversation history.
      final previousMessages = await _chatService
          .getMessages(widget.conversationId)
          .first;

      // 5. Prepare conversation context.
      final chatHistory = previousMessages.map((message) {
        return {
          'role': message.sender == MessageSender.user
              ? 'user'
              : 'assistant',
          'content': message.text,
        };
      }).toList();

      // 6. Send request through Cloudflare Worker.
      final response = await http.post(
        Uri.parse(workerUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $idToken',
        },
        body: jsonEncode({
          'messages': [
            {
              'role': 'system',
              'content': '''
${DeKUTKnowledgeBase.systemKnowledge}

You are the DeKUT Admissions & Academic AI Guide.

Help prospective students and other users understand
Dedan Kimathi University of Technology (DeKUT).

Answer the user's actual question directly.
Be friendly, accurate and concise.
Use the official DeKUT requirements provided in your knowledge base.
Do not invent admission requirements, course details or fees.
If information is unavailable, clearly say so.
'''
            },
            ...chatHistory,
          ],
        }),
      );

      String reply;

      // 7. Process AI response.
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        reply = data['choices'][0]['message']['content']
            .toString()
            .trim();

        if (reply.isEmpty) {
          reply = _localFallback(text);
        }
      } else {
        debugPrint(
          'Cloudflare AI error: ${response.statusCode}',
        );
        debugPrint('Cloudflare response: ${response.body}');

        reply = _localFallback(text);
      }

      if (!mounted) return;

      // 8. Save assistant response to Firestore.
      await _chatService.addMessage(
        conversationId: widget.conversationId,
        sender: MessageSender.assistant,
        text: reply,
      );

      if (!mounted) return;

      _scrollToBottom();
    } catch (e) {
      debugPrint('AI chat error: $e');

      if (!mounted) return;

      // Only save a fallback if the user's message
      // was successfully saved to Firestore.
      if (userMessageSaved) {
        try {
          final messages = await _chatService
              .getMessages(widget.conversationId)
              .first;

          final lastMessage =
              messages.isNotEmpty ? messages.last : null;

          if (lastMessage == null ||
              lastMessage.sender != MessageSender.assistant) {
            final fallback = _localFallback(text);

            await _chatService.addMessage(
              conversationId: widget.conversationId,
              sender: MessageSender.assistant,
              text: fallback,
            );
          }
        } catch (firestoreError) {
          debugPrint('Firestore error: $firestoreError');

          _showError(
            'Unable to complete your request. Please try again.',
          );
        }
      } else {
        _showError(
          'Unable to authenticate or save your message. '
          'Please try again.',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _scrollToBottom();
      }
    }
  }

  // Local DeKUT knowledge fallback.
  String _localFallback(String query) {
    final queryLower = query.toLowerCase();

    if (queryLower.contains('bbit') ||
        queryLower.contains('business information technology')) {
      return '''
📌 BSc. Business Information Technology (BBIT)

• Minimum Mean Grade: C+
• Subject Requirements: C+ in Mathematics and C+ in English/Kiswahili.
• Duration: 4 Academic Years.

For the latest official requirements, confirm with DeKUT.
''';
    }

    if (queryLower.contains('computer science') ||
        queryLower.contains('cs')) {
      return '''
📌 BSc. Computer Science (DeKUT)

• Minimum Mean Grade: C+
• Subject Requirements: C+ in Mathematics and C+ in Physics.
• Duration: 4 Academic Years.

For the latest official requirements, confirm with DeKUT.
''';
    }

    if (queryLower.contains('nursing')) {
      return '''
📌 BSc. Nursing (DeKUT)

• Minimum Mean Grade: C+
• Subject Requirements: C+ in English/Kiswahili,
  Mathematics/Physics, Chemistry and Biology.

For the latest official requirements, confirm with DeKUT.
''';
    }

    if (queryLower.contains('engineering') ||
        queryLower.contains('civil') ||
        queryLower.contains('mechanical') ||
        queryLower.contains('mechatronic') ||
        queryLower.contains('electrical')) {
      return '''
📌 DeKUT Engineering Programmes

• General minimum mean grade: C+
• Core subject requirements may include Mathematics,
  Physics and Chemistry.

Please confirm the specific programme requirements
using the official university information.
''';
    }

    if (queryLower.contains('cutoff') ||
        queryLower.contains('point') ||
        queryLower.contains('cluster')) {
      return '''
DeKUT programme cutoffs vary by admission year and
KUCCPS placement.

The actual cutoff depends on the programme and
competition for available places.

Please check the latest KUCCPS placement information
for the relevant admission year.
''';
    }

    if (queryLower.contains('location') ||
        queryLower.contains('where') ||
        queryLower.contains('visit')) {
      return '''
Dedan Kimathi University of Technology (DeKUT)
is located in Nyeri, Kenya, approximately 6 km
from Nyeri town along the Nyeri-Nyahururu highway.

You can visit the university website for more details.
''';
    }

    return '''
I am your DeKUT AI Guide.

I can help you explore:

• DeKUT degree and diploma programmes.
• Admission requirements.
• KCSE qualifications.
• Application procedures.
• University information.
• Career opportunities.

Please try asking me a more specific question.
''';
  }

  void _showError(String message) {
    if (!mounted) return;

    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Chat message bubble.
  Widget _buildMessage(MessageModel message) {
    final isUser = message.sender == MessageSender.user;

    return Align(
      alignment:
          isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 760),
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isUser
              ? const Color(0xFFE6F4EC)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isUser) ...[
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.smart_toy_rounded,
                    color: primaryGreen,
                    size: 18,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'DeKUT AI',
                    style: TextStyle(
                      color: darkGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
            SelectableText(
              message.text,
              style: const TextStyle(
                color: Color(0xFF202124),
                fontSize: 14,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Typing indicator.
  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: primaryGreen,
              ),
            ),
            SizedBox(width: 12),
            Text(
              'DeKUT AI is thinking...',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Suggested questions.
  Widget _buildSuggestion(String question) {
    return ActionChip(
      label: Text(
        question,
        style: const TextStyle(fontSize: 12),
      ),
      backgroundColor: Colors.white,
      side: BorderSide(color: Colors.grey.shade300),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onPressed: _isLoading
          ? null
          : () => _sendMessage(question),
    );
  }

  // Empty conversation welcome screen.
  Widget _buildWelcomeScreen() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 65,
                width: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2F0E8),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.smart_toy_rounded,
                  size: 34,
                  color: primaryGreen,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'How can I help you today?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Your DeKUT university assistant. Explore programmes, '
                'admissions, KCSE requirements and campus life.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 30),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Suggested questions',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildSuggestion(
                    'What courses does DeKUT offer?',
                  ),
                  _buildSuggestion(
                    'What are the requirements for BSc IT?',
                  ),
                  _buildSuggestion(
                    'How do I apply to DeKUT?',
                  ),
                  _buildSuggestion(
                    'Tell me about campus life.',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Top header inside the chat panel.
  Widget _buildChatHeader() {
    return Container(
      height: 65,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.smart_toy_rounded,
            color: primaryGreen,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.conversationTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF202124),
                  ),
                ),
                const Text(
                  'Your DeKUT university assistant',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE7F4EC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 4,
                  backgroundColor: primaryGreen,
                ),
                SizedBox(width: 6),
                Text(
                  'AI Assistant',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Message composer.
  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6F5),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.grey.shade300,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    minLines: 1,
                    maxLines: 5,
                    textCapitalization:
                        TextCapitalization.sentences,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: const InputDecoration(
                      hintText: 'Message DeKUT AI...',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: primaryGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    onPressed: _isLoading
                        ? null
                        : () => _sendMessage(),
                    icon: const Icon(
                      Icons.arrow_upward_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    tooltip: 'Send message',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF9FAFB),
      child: Column(
        children: [
          _buildChatHeader(),

          Expanded(
            child: StreamBuilder<List<MessageModel>>(
              stream: _chatService.getMessages(
                widget.conversationId,
              ),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Unable to load messages.\n${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                if (snapshot.connectionState ==
                        ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: primaryGreen,
                    ),
                  );
                }

                final messages = snapshot.data ?? [];

                if (messages.isEmpty) {
                  return _buildWelcomeScreen();
                }

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  itemCount:
                      messages.length + (_isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == messages.length) {
                      return _buildTypingIndicator();
                    }

                    return _buildMessage(messages[index]);
                  },
                );
              },
            ),
          ),

          _buildMessageInput(),
        ],
      ),
    );
  }
}
