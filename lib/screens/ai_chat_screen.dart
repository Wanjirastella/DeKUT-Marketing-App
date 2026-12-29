import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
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

  final ChatService _chatService = ChatService();
  late final Stream<List<MessageModel>> _messagesStream;

  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = false;

  static String get _groqApiKey => dotenv.env['GROQ_API_KEY'] ?? '';

  @override
  void initState() {
    super.initState();
    _messagesStream = _chatService.getMessages(widget.conversationId);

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

  String? _extractReplyContent(String responseBody) {
    final decoded = jsonDecode(responseBody);
    if (decoded is! Map<String, dynamic>) return null;

    final choices = decoded['choices'];
    if (choices is! List || choices.isEmpty) return null;

    final firstChoice = choices.first;
    if (firstChoice is! Map<String, dynamic>) return null;

    final message = firstChoice['message'];
    if (message is! Map<String, dynamic>) return null;

    final content = message['content']?.toString().trim();
    if (content == null || content.isEmpty) return null;

    return content;
  }

  Future<void> _sendMessage([String? suggestedQuestion]) async {
    final text = (suggestedQuestion ?? _messageController.text).trim();

    if (text.isEmpty || _isLoading) return;

    if (_groqApiKey.isEmpty) {
      _showError('Groq API key is missing. Check your .env file.');
      return;
    }

    setState(() {
      _isLoading = true;
      _messageController.clear();
    });

    List<MessageModel> latestMessages = [];

    try {
      await _chatService.addMessage(
        conversationId: widget.conversationId,
        sender: MessageSender.user,
        text: text,
      );

      if (!mounted) return;

      _scrollToBottom();

      latestMessages =
          await _chatService.getMessages(widget.conversationId).first;

      final chatHistory = latestMessages.map((message) {
        return {
          'role':
              message.sender == MessageSender.user ? 'user' : 'assistant',
          'content': message.text,
        };
      }).toList();

      final uri = Uri.parse(
        'https://api.groq.com/openai/v1/chat/completions',
      );

      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_groqApiKey',
        },
        body: jsonEncode({
          'model': 'openai/gpt-oss-120b',
          'messages': [
            {
              'role': 'system',
              'content': '''
${DeKUTKnowledgeBase.systemKnowledge}

You are the DeKUT Admissions & Academic AI Guide for Dedan Kimathi University of Technology (DeKUT).

Your goals:
1. Help prospective students and visitors explore DeKUT courses, understand admission pathways, and narrow down suitable programmes based on their KCSE grades, subject strengths, and interests.
2. Answer questions directly, clearly, and concisely.
3. Never invent or guess KCSE cutoffs, cluster points, tuition fees, or programme entry requirements.
4. When a user asks about a programme or detail not explicitly listed in the knowledge base above (for example, Bachelor of Commerce / BCom):
   - Clearly note that it is not currently listed in your local knowledge base.
   - Recommend verifying official programme offerings, requirements, and cutoffs through DeKUT Admissions or KUCCPS.
   - Suggest relevant programmes or study pathways from the knowledge base that fit the user's interests, or ask a couple of brief questions (such as KCSE mean grade, key subjects, and career goals) to help match options.
5. Mention the KCSE Evaluator tool when a student wants a structured grade-by-grade check.
'''
            },
            ...chatHistory,
          ],
          'temperature': 0.3,
        }),
      );

      String reply;

      if (response.statusCode == 200) {
        reply = _extractReplyContent(response.body) ?? _localFallback(text);
      } else {
        debugPrint('Groq error: ${response.statusCode}');
        debugPrint('Groq response: ${response.body}');
        reply = _localFallback(text);
      }

      if (!mounted) return;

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

      try {
        final lastMessage =
            latestMessages.isNotEmpty ? latestMessages.last : null;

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
        _showError('Unable to complete your request. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _scrollToBottom();
      }
    }
  }

  String _localFallback(String query) {
    final queryLower = query.toLowerCase();

    if (queryLower.contains('bcom') ||
        queryLower.contains('commerce') ||
        queryLower.contains('business')) {
      return '''
I don't have official details for BCom / Commerce listed in my current knowledge base.

To help you move forward:
- Please confirm programme availability, entry requirements, and cutoffs directly with DeKUT Admissions or KUCCPS.
- If you share your KCSE mean grade, subject grades, and career interests, I can help match you with relevant DeKUT programmes in our knowledge base or suggest using the KCSE Evaluator.
''';
    }

    if (queryLower.contains('computer science') ||
        queryLower.contains('cs')) {
      return '''
📌 BSc. Computer Science (from DeKUT Knowledge Base)

- Mean Grade: C+
- Requirements: Math C+, Physics C+, Chemistry C+
- Indicative Cutoff Cluster Points: ~40.2

Please verify current intake requirements and cutoffs with official DeKUT or KUCCPS sources.
''';
    }

    if (queryLower.contains('information technology') ||
        queryLower.contains('bsc it') ||
        queryLower.contains('it')) {
      return '''
📌 BSc. Information Technology (from DeKUT Knowledge Base)

- Mean Grade: C+
- Requirements: Math C, English C
- Indicative Cutoff Cluster Points: ~33.1

Please verify current intake requirements and cutoffs with official DeKUT or KUCCPS sources.
''';
    }

    if (queryLower.contains('engineering') ||
        queryLower.contains('civil') ||
        queryLower.contains('mechanical') ||
        queryLower.contains('electrical')) {
      return '''
📌 DeKUT Engineering Programmes (from DeKUT Knowledge Base)

- BSc. Electrical & Electronic Engineering (C+, Math/Physics/Chemistry C+, ~40.1)
- BSc. Civil Engineering (C+, Math/Physics/Chemistry C+, ~40.2)
- BSc. Mechanical Engineering (C+, Math/Physics/Chemistry C+, ~39.8)

Please confirm exact programme prerequisites and cutoffs with DeKUT or KUCCPS.
''';
    }

    if (queryLower.contains('cutoff') ||
        queryLower.contains('point') ||
        queryLower.contains('cluster')) {
      return '''
Cutoff cluster points vary by admission cycle, programme demand, and KUCCPS placement.

Check the latest KUCCPS and DeKUT admissions information for the specific intake year, or use the KCSE Evaluator to check your subjects against listed requirements.
''';
    }

    if (queryLower.contains('location') ||
        queryLower.contains('where') ||
        queryLower.contains('visit')) {
      return '''
Dedan Kimathi University of Technology (DeKUT) is located in Nyeri, Kenya, along the Nyeri–Nyahururu highway.

Check DeKUT's official website and admissions office for current campus visit and application guidance.
''';
    }

    return '''
I am your DeKUT Admissions & Academic AI Guide.

I can help you:
- Explore DeKUT programmes and entry requirements in our knowledge base.
- Narrow down courses based on your KCSE grades, subjects, and interests.
- Point you to official DeKUT / KUCCPS channels for unlisted programmes or current cutoffs.

Ask a question about a course, admissions, or your KCSE grades to get started.
''';
  }

  void _showError(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildMessage(MessageModel message) {
    final isUser = message.sender == MessageSender.user;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        margin: const EdgeInsets.symmetric(vertical: 7),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isUser ? primaryGreen : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(17),
            topRight: const Radius.circular(17),
            bottomLeft: Radius.circular(isUser ? 17 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 17),
          ),
          border: isUser ? null : Border.all(color: Colors.grey.shade200),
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
                    size: 16,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'DeKUT AI',
                    style: TextStyle(
                      color: primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            SelectableText(
              message.text,
              style: TextStyle(
                color: isUser ? Colors.white : Colors.black87,
                fontSize: 13.5,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade200),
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
            SizedBox(width: 10),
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
      onPressed: _isLoading ? null : () => _sendMessage(question),
    );
  }

  Widget _buildWelcomeContent() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 650),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 30,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: const BoxDecoration(
                  color: Color(0xFFE2F0E8),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.smart_toy_rounded,
                  size: 38,
                  color: primaryGreen,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Hello! Welcome to DeKUT AI.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Ask me about courses, admissions, requirements '
                'and life at DeKUT.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'TRY ASKING',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 9,
                runSpacing: 9,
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildComposer() {
    return Container(
      padding: EdgeInsets.only(
        left: 14,
        right: 14,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: _messageController,
                  minLines: 1,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _sendMessage(),
                  decoration: InputDecoration(
                    hintText: 'Ask DeKUT AI anything...',
                    filled: true,
                    fillColor: const Color(0xFFF3F5F4),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Container(
                decoration: const BoxDecoration(
                  color: primaryGreen,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: _isLoading ? null : () => _sendMessage(),
                  icon: const Icon(
                    Icons.send_rounded,
                    color: Colors.white,
                  ),
                  tooltip: 'Send message',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F6),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<MessageModel>>(
              stream: _messagesStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Unable to load messages.\n${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: primaryGreen,
                    ),
                  );
                }

                final messages = snapshot.data ?? [];

                if (messages.isEmpty) {
                  return _buildWelcomeContent();
                }

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  itemCount: messages.length + (_isLoading ? 1 : 0),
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
          _buildComposer(),
        ],
      ),
    );
  }
}