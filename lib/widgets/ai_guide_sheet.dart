import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../data/dekut_knowledge_base.dart';
import '../screens/kcse_evaluator_screen.dart';

class AiGuideSheet extends StatefulWidget {
  const AiGuideSheet({super.key});

  @override
  State<AiGuideSheet> createState() => _AiGuideSheetState();
}

class _AiGuideSheetState extends State<AiGuideSheet> {

  static const String workerUrl =
      'https://dekut-marketing-backend.wanjirastella90.workers.dev/';

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, String>> _messages = [
    {
      'sender': 'ai',
      'text':
          'Hello! I am your DeKUT AI Guide. Ask me anything about degree courses, cutoffs, entry requirements, or click below to match your KCSE grades!'
    }
  ];

  bool _isLoading = false;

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

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();

    if (text.isEmpty || _isLoading) return;

    setState(() {
      _messages.add({'sender': 'user', 'text': text});
      _isLoading = true;
      _controller.clear();
    });

    _scrollToBottom();

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception('Please sign in to use the AI Guide.');
      }

      final idToken = await user.getIdToken();

      if (idToken == null || idToken.isEmpty) {
        throw Exception('Unable to authenticate your session.');
      }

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
Answer the student's actual question directly.
Be friendly, accurate and concise.
Use official DeKUT requirements provided in your knowledge base.
Do not invent admission requirements or course details.
If information is unavailable, clearly say so.
'''
            },
            ..._messages
                .where((msg) =>
                    msg['sender'] == 'user' ||
                    msg['sender'] == 'ai')
                .map((msg) => {
                      'role': msg['sender'] == 'user'
                          ? 'user'
                          : 'assistant',
                      'content': msg['text'] ?? '',
                    }),
          ],
        }),
      );

      if (response.statusCode != 200) {
        debugPrint(
          'Cloudflare AI Guide error: '
          '${response.statusCode} ${response.body}',
        );

        throw Exception('AI service returned an error.');
      }

      final data = jsonDecode(response.body);
      final String reply =
          data['choices'][0]['message']['content']
              .toString()
              .trim();

      if (reply.isEmpty) {
        throw Exception('The AI returned an empty response.');
      }

      if (!mounted) return;

      setState(() {
        _messages.add({'sender': 'ai', 'text': reply});
      });
    } catch (e) {
      debugPrint('AI Guide error: $e');

      if (mounted) {
        _useLocalFallback(text);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _scrollToBottom();
      }
    }
  }

  /// Local DeKUT knowledge fallback.
  void _useLocalFallback(String query) {
    final queryLower = query.toLowerCase();
    String reply;

    if (queryLower.contains('bbit') ||
        queryLower.contains('business information technology')) {
      reply = '''
📌 BSc. Business Information Technology (BBIT)

• Minimum Mean Grade: C+
• Subject Requirements: C+ in Mathematics and C+ in English/Kiswahili.
• Duration: 4 Academic Years.

Please confirm current requirements with DeKUT.
''';
    } else if (queryLower.contains('computer science') ||
        queryLower.contains('cs')) {
      reply = '''
📌 BSc. Computer Science (DeKUT)

• Minimum Mean Grade: C+
• Subject Requirements: C+ in Mathematics and C+ in Physics.
• Duration: 4 Academic Years.

Please confirm current requirements with DeKUT.
''';
    } else if (queryLower.contains('nursing')) {
      reply = '''
📌 BSc. Nursing (DeKUT)

• Minimum Mean Grade: C+
• Subject Requirements: C+ in English/Kiswahili,
  Mathematics/Physics, Chemistry and Biology.

Please confirm current requirements with DeKUT.
''';
    } else if (queryLower.contains('civil') ||
        queryLower.contains('mechanical') ||
        queryLower.contains('mechatronic') ||
        queryLower.contains('electrical') ||
        queryLower.contains('engineering')) {
      reply = '''
📌 DeKUT Engineering Programmes

• General minimum Mean Grade: C+
• Core requirements may include Mathematics,
  Physics and Chemistry.

Please confirm the specific programme requirements with DeKUT.
''';
    } else if (queryLower.contains('cutoff') ||
        queryLower.contains('point') ||
        queryLower.contains('cluster')) {
      reply = '''
DeKUT cluster cutoffs vary annually according to KUCCPS placement.
They depend on the programme and competition for available places.

Please check the latest KUCCPS placement information.
''';
    } else if (queryLower.contains('location') ||
        queryLower.contains('where') ||
        queryLower.contains('visit')) {
      reply = '''
Dedan Kimathi University of Technology (DeKUT)
is located in Nyeri, Kenya, approximately 6 km
from Nyeri town along the Nyeri-Nyahururu highway.
''';
    } else {
      reply = '''
ℹ️ DeKUT Quick Information

DeKUT offers programmes across Engineering,
Computer Science, IT, Health Sciences and Business.

General degree entry normally requires a KCSE mean grade
of C+, subject to programme-specific requirements.

Use the KCSE Course Matcher to check your qualifications.
''';
    }

    setState(() {
      _messages.add({'sender': 'ai', 'text': reply});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF006837);

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            decoration: const BoxDecoration(
              color: primaryGreen,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFFFB800),
                  child: Icon(
                    Icons.smart_toy,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DeKUT AI Guide',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Powered by DeKUT AI',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const KcseEvaluatorScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.grade,
                  color: Colors.black87,
                ),
                label: const Text(
                  'Check Course Qualification with KCSE Grades',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB800),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
          Flexible(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              shrinkWrap: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isUser = msg['sender'] == 'user';

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(12),
                    constraints: BoxConstraints(
                      maxWidth:
                          MediaQuery.of(context).size.width * 0.78,
                    ),
                    decoration: BoxDecoration(
                      color: isUser
                          ? primaryGreen
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: SelectableText(
                      msg['text'] ?? '',
                      style: TextStyle(
                        color: isUser
                            ? Colors.white
                            : Colors.black87,
                        fontSize: 13.5,
                        height: 1.3,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8),
              child: CircularProgressIndicator(
                color: primaryGreen,
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: InputDecoration(
                      hintText: 'Type your question...',
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(
                    Icons.send,
                    color: primaryGreen,
                  ),
                  onPressed: _isLoading ? null : _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
