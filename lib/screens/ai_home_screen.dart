
import 'package:flutter/material.dart';

import '../models/chat_model.dart';
import '../services/chat_service.dart';
import 'ai_chat_screen.dart';
import 'kcse_evaluator_screen.dart';

class AiHomeScreen extends StatefulWidget {
  const AiHomeScreen({super.key});

  @override
  State<AiHomeScreen> createState() => _AiHomeScreenState();
}

class _AiHomeScreenState extends State<AiHomeScreen> {
  static const Color primaryGreen = Color(0xFF006837);
  static const Color darkGreen = Color(0xFF004D25);
  static const Color accentGold = Color(0xFFFFB800);

  final ChatService _chatService = ChatService();
  final TextEditingController _searchController =
      TextEditingController();

  String _searchQuery = '';

  String? _selectedConversationId;
  String _selectedConversationTitle = 'DeKUT AI';
  String? _selectedInitialQuestion;

  bool _isCreatingChat = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Create a Firestore conversation and display it on the right.
  Future<void> _newChat({
    String? initialQuestion,
    String title = 'New Chat',
  }) async {
    if (_isCreatingChat) return;

    setState(() => _isCreatingChat = true);

    try {
      final conversationId =
          await _chatService.createConversation(title: title);

      if (!mounted) return;

      setState(() {
        _selectedConversationId = conversationId;
        _selectedConversationTitle = title;
        _selectedInitialQuestion = initialQuestion;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to create chat: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isCreatingChat = false);
      }
    }
  }

  // Load an existing conversation in the right panel.
  void _openConversation(ChatModel chat) {
    setState(() {
      _selectedConversationId = chat.id;
      _selectedConversationTitle = chat.title;
      _selectedInitialQuestion = null;
    });
  }

  void _closeConversation() {
    setState(() {
      _selectedConversationId = null;
      _selectedConversationTitle = 'DeKUT AI';
      _selectedInitialQuestion = null;
    });
  }

  // Open the existing KCSE evaluator.
  void _openEvaluator() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const KcseEvaluatorScreen(),
      ),
    );
  }

  // Sidebar tool card.
  Widget _buildToolCard({
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
    Color color = primaryGreen,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 11,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.grey.shade200,
              ),
            ),
            child: Row(
              children: [
                Container(
                  height: 37,
                  width: 37,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: Color(0xFF202124),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 12,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Sidebar heading.
  Widget _buildSidebarHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 16, 18),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [darkGreen, primaryGreen],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 23,
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DeKUT AI',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 19,
                    color: darkGreen,
                  ),
                ),
                Text(
                  'Your university assistant',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Conversation search.
  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value.trim();
          });
        },
        decoration: InputDecoration(
          hintText: 'Search conversations',
          hintStyle: const TextStyle(fontSize: 12),
          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 19,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  tooltip: 'Clear search',
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                  icon: const Icon(Icons.close, size: 17),
                )
              : null,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: const BorderSide(
              color: primaryGreen,
            ),
          ),
        ),
      ),
    );
  }

  // New chat button.
  Widget _buildNewChatButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 12, 15, 17),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: _isCreatingChat ? null : () => _newChat(),
          icon: _isCreatingChat
              ? const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(
                  Icons.add_rounded,
                  size: 19,
                ),
          label: const Text(
            'New Chat',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryGreen,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 13),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(11),
            ),
          ),
        ),
      ),
    );
  }

  // Tool shortcuts.
  Widget _buildTools() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 3,
              bottom: 10,
            ),
            child: Text(
              'EXPLORE WITH AI',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
                fontSize: 10,
                letterSpacing: 1,
              ),
            ),
          ),

          _buildToolCard(
            icon: Icons.fact_check_rounded,
            title: 'KCSE Evaluator',
            description: 'Evaluate your KCSE qualifications',
            color: accentGold,
            onTap: _openEvaluator,
          ),

          _buildToolCard(
            icon: Icons.menu_book_rounded,
            title: 'Course Finder',
            description: 'Discover DeKUT programmes',
            onTap: () => _newChat(
              title: 'Course Finder',
              initialQuestion:
                  'Help me explore courses offered at DeKUT. '
                  'Ask about my interests and KCSE subjects if needed, '
                  'and recommend relevant programmes using verified information.',
            ),
          ),

          _buildToolCard(
            icon: Icons.assignment_outlined,
            title: 'Application Guide',
            description: 'Learn how to apply to DeKUT',
            onTap: () => _newChat(
              title: 'Application Guide',
              initialQuestion:
                  'Guide me through applying to DeKUT. Explain the '
                  'application process step by step using verified information.',
            ),
          ),

          _buildToolCard(
            icon: Icons.work_outline_rounded,
            title: 'Career Guide',
            description: 'Explore possible career paths',
            onTap: () => _newChat(
              title: 'Career Guide',
              initialQuestion:
                  'Help me explore career opportunities related to '
                  'courses offered at DeKUT. Explain possible career '
                  'paths and the skills required.',
            ),
          ),
        ],
      ),
    );
  }

  // Individual history item.
  Widget _buildConversationTile(ChatModel chat) {
    final isSelected = _selectedConversationId == chat.id;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 2,
      ),
      child: Material(
        color: isSelected
            ? const Color(0xFFE5F1E9)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          borderRadius: BorderRadius.circular(9),
          onTap: () => _openConversation(chat),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.chat_bubble_outline_rounded,
                  size: 16,
                  color: isSelected
                      ? primaryGreen
                      : Colors.grey.shade600,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chat.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.w500,
                          color: const Color(0xFF303030),
                        ),
                      ),
                      if (chat.lastMessage.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          chat.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Firestore conversation history.
  Widget _buildHistory() {
    return StreamBuilder<List<ChatModel>>(
      stream: _chatService.getConversations(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: primaryGreen,
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Unable to load conversations.',
              style: TextStyle(
                color: Colors.red.shade700,
                fontSize: 11,
              ),
            ),
          );
        }

        final conversations = snapshot.data ?? [];

        final filtered = conversations.where((chat) {
          final query = _searchQuery.toLowerCase();

          return chat.title.toLowerCase().contains(query) ||
              chat.lastMessage.toLowerCase().contains(query);
        }).toList();

        if (filtered.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.forum_outlined,
                    size: 30,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 9),
                  Text(
                    _searchQuery.isEmpty
                        ? 'No conversations yet'
                        : 'No matching conversations',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 15),
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            return _buildConversationTile(filtered[index]);
          },
        );
      },
    );
  }

  // Complete left sidebar.
  Widget _buildSidebar({required bool mobile}) {
    return Container(
      width: mobile ? double.infinity : 300,
      color: const Color(0xFFF7F8F7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSidebarHeader(),

          _buildSearch(),

          _buildNewChatButton(),

          _buildTools(),

          const SizedBox(height: 12),

          Divider(
            height: 1,
            color: Colors.grey.shade300,
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 12, 10),
            child: Row(
              children: [
                const Icon(
                  Icons.history_rounded,
                  size: 17,
                  color: primaryGreen,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Chat History',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  'Recent',
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: _buildHistory(),
          ),

          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Colors.grey.shade200,
                ),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.school_outlined,
                  color: primaryGreen,
                  size: 19,
                ),
                SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'DeKUT Admissions & Academic Guide',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Welcome panel when no conversation is selected.
  Widget _buildWelcomePanel() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            height: 65,
            padding: const EdgeInsets.symmetric(horizontal: 25),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.shade200,
                ),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.smart_toy_rounded,
                  color: primaryGreen,
                  size: 23,
                ),
                SizedBox(width: 12),
                Text(
                  'DeKUT AI',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(25),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 600,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE5F1E9),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(
                          Icons.smart_toy_rounded,
                          size: 40,
                          color: primaryGreen,
                        ),
                      ),
                      const SizedBox(height: 25),

                      const Text(
                        'How can I help you today?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 27,
                          color: darkGreen,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Ask me anything about Dedan Kimathi University '
                        'of Technology, programmes, admissions, '
                        'KCSE requirements and campus life.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                          height: 1.7,
                        ),
                      ),

                      const SizedBox(height: 28),

                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _buildWelcomeSuggestion(
                            'What courses does DeKUT offer?',
                          ),
                          _buildWelcomeSuggestion(
                            'How do I apply?',
                          ),
                          _buildWelcomeSuggestion(
                            'What are the admission requirements?',
                          ),
                          _buildWelcomeSuggestion(
                            'Tell me about campus life.',
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      ElevatedButton.icon(
                        onPressed: _isCreatingChat
                            ? null
                            : () => _newChat(),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Start a new conversation'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSuggestion(String question) {
    return ActionChip(
      label: Text(
        question,
        style: const TextStyle(fontSize: 11),
      ),
      backgroundColor: const Color(0xFFF7F9F8),
      side: BorderSide(
        color: Colors.grey.shade300,
      ),
      onPressed: _isCreatingChat
          ? null
          : () => _newChat(
                title: question,
                initialQuestion: question,
              ),
    );
  }

  // Right-hand chat panel.
  Widget _buildChatPanel() {
    if (_selectedConversationId == null) {
      return _buildWelcomePanel();
    }

    return AiChatScreen(
      key: ValueKey(_selectedConversationId),
      conversationId: _selectedConversationId!,
      conversationTitle: _selectedConversationTitle,
      initialQuestion: _selectedInitialQuestion,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 850;

        if (isMobile) {
          // Mobile: show either the sidebar or the conversation.
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: _selectedConversationId != null
                ? AppBar(
                    backgroundColor: Colors.white,
                    foregroundColor: darkGreen,
                    elevation: 0,
                    leading: IconButton(
                      tooltip: 'Back to sidebar',
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: _closeConversation,
                    ),
                    title: Text(
                      _selectedConversationTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : null,
            body: SafeArea(
              top: _selectedConversationId == null,
              child: _selectedConversationId == null
                  ? _buildSidebar(mobile: true)
                  : _buildChatPanel(),
            ),
          );
        }

        // Desktop/tablet: permanent two-panel workspace.
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Row(
              children: [
                _buildSidebar(mobile: false),

                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: Colors.grey.shade200,
                ),

                Expanded(
                  child: _buildChatPanel(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
