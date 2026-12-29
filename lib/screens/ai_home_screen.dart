import 'package:firebase_auth/firebase_auth.dart';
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
  static const Color accentGold = Color(0xFFD4AC45);
  static const Color pageBackground = Color(0xFFF7F9F8);

  final ChatService _chatService = ChatService();
  late final Stream<List<ChatModel>> _conversationsStream;

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String _searchQuery = '';

  String? _selectedConversationId;
  String _selectedConversationTitle = 'DeKUT AI';
  String? _selectedInitialQuestion;

  bool _isCreatingChat = false;

  @override
  void initState() {
    super.initState();
    _conversationsStream = _chatService.getConversations();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------
  // CHAT MANAGEMENT
  // ---------------------------------------------------------

  Future<void> _newChat({
    String? initialQuestion,
    String title = 'New Chat',
  }) async {
    if (_isCreatingChat) return;

    if (FirebaseAuth.instance.currentUser == null) {
      _showMessage('Please sign in to use DeKUT AI.');
      return;
    }

    setState(() => _isCreatingChat = true);

    try {
      final id = await _chatService.createConversation(
        title: title,
      );

      if (!mounted) return;

      setState(() {
        _selectedConversationId = id;
        _selectedConversationTitle = title;
        _selectedInitialQuestion = initialQuestion;
        _messageController.clear();
      });
    } catch (e) {
      if (mounted) {
        _showMessage('Unable to create chat. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isCreatingChat = false);
      }
    }
  }

  Future<void> _sendWelcomeMessage() async {
    final question = _messageController.text.trim();

    if (question.isEmpty || _isCreatingChat) return;

    final title =
        question.length > 35 ? '${question.substring(0, 35)}...' : question;

    await _newChat(
      title: title,
      initialQuestion: question,
    );
  }

  void _openConversation(ChatModel chat) {
    setState(() {
      _selectedConversationId = chat.id;
      _selectedConversationTitle = chat.title;
      _selectedInitialQuestion = null;
      _messageController.clear();
    });
  }

  void _closeConversation() {
    setState(() {
      _selectedConversationId = null;
      _selectedConversationTitle = 'DeKUT AI';
      _selectedInitialQuestion = null;
      _messageController.clear();
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ---------------------------------------------------------
  // AI TOOLS
  // ---------------------------------------------------------

  void _openEvaluator() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const KcseEvaluatorScreen(),
      ),
    );
  }

  void _openCourseFinder() {
    _newChat(
      title: 'Course Finder',
      initialQuestion:
          'Help me explore courses offered at DeKUT. '
          'Ask about my interests and KCSE subjects if needed, '
          'and recommend relevant programmes using verified information.',
    );
  }

  void _openApplicationGuide() {
    _newChat(
      title: 'Application Guide',
      initialQuestion:
          'Guide me through applying to DeKUT. '
          'Explain the application process step by step '
          'using verified information.',
    );
  }

  void _openCareerGuide() {
    _newChat(
      title: 'Career Guide',
      initialQuestion:
          'Help me explore career opportunities related to '
          'courses offered at DeKUT. Explain possible career '
          'paths and the skills required.',
    );
  }

  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _searchQuery = '';
    });
  }

  // ---------------------------------------------------------
  // HEADER
  // ---------------------------------------------------------

  Widget _buildHeader({bool showMenu = false, bool showBackButton = true}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 18, 14, 18),
      child: Row(
        children: [
          if (showBackButton) ...[
            IconButton(
              tooltip: 'Back to DeKUT Marketing',
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_rounded),
              color: darkGreen,
            ),
          ],
          if (showMenu) ...[
            Builder(
              builder: (context) {
                return IconButton(
                  tooltip: 'Open navigation',
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: const Icon(Icons.menu_rounded),
                  color: darkGreen,
                );
              },
            ),
            const SizedBox(width: 4),
          ],
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [darkGreen, primaryGreen],
              ),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 24,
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
                SizedBox(height: 3),
                Text(
                  'Your university assistant',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'New chat',
            onPressed: _isCreatingChat ? null : () => _newChat(),
            icon: const Icon(
              Icons.add_circle_outline_rounded,
            ),
            color: primaryGreen,
            iconSize: 26,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // WELCOME AREA
  // ---------------------------------------------------------

  Widget _buildWelcome() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F3EC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: primaryGreen,
                  size: 15,
                ),
                SizedBox(width: 6),
                Text(
                  'YOUR DEKUT GUIDE',
                  style: TextStyle(
                    color: primaryGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    letterSpacing: 0.7,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 19),
          const Text(
            'Hello! How can I help you today?',
            style: TextStyle(
              fontSize: 27,
              height: 1.25,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Explore courses, understand admission requirements, '
            'and discover opportunities at Dedan Kimathi '
            'University of Technology.',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // MESSAGE COMPOSER
  // ---------------------------------------------------------

  Widget _buildComposer() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 8, 8, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.grey.shade300,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                minLines: 1,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendWelcomeMessage(),
                decoration: const InputDecoration(
                  hintText: 'Ask DeKUT AI anything...',
                  border: InputBorder.none,
                  isDense: true,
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
                onPressed: _isCreatingChat ? null : _sendWelcomeMessage,
                icon: _isCreatingChat
                    ? const SizedBox(
                        height: 19,
                        width: 19,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(
                        Icons.arrow_upward_rounded,
                        color: Colors.white,
                      ),
                tooltip: 'Send message',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // SUGGESTED QUESTIONS
  // ---------------------------------------------------------

  Widget _buildSuggestions() {
    final questions = [
      'What courses does DeKUT offer?',
      'How do I apply to DeKUT?',
      'What are the admission requirements?',
      'Tell me about campus life.',
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TRY ASKING',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 11),
          Wrap(
            spacing: 8,
            runSpacing: 9,
            children: questions.map((question) {
              return ActionChip(
                label: Text(
                  question,
                  style: const TextStyle(fontSize: 11),
                ),
                backgroundColor: Colors.white,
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
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // SECTION TITLES
  // ---------------------------------------------------------

  Widget _buildSectionTitle(
    String title, {
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: darkGreen,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // TOOL CARDS - MOBILE
  // ---------------------------------------------------------

  Widget _buildToolCard({
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
    Color color = primaryGreen,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.grey.shade200,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 37,
                width: 37,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),
              const SizedBox(height: 11),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 10,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileTools() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 11,
        mainAxisSpacing: 11,
        childAspectRatio: 1.45,
        children: [
          _buildToolCard(
            icon: Icons.fact_check_rounded,
            title: 'KCSE Evaluator',
            description: 'Check your qualifications',
            color: accentGold,
            onTap: _openEvaluator,
          ),
          _buildToolCard(
            icon: Icons.menu_book_rounded,
            title: 'Course Finder',
            description: 'Explore DeKUT programmes',
            onTap: _openCourseFinder,
          ),
          _buildToolCard(
            icon: Icons.assignment_outlined,
            title: 'Application Guide',
            description: 'Learn how to apply',
            onTap: _openApplicationGuide,
          ),
          _buildToolCard(
            icon: Icons.work_outline_rounded,
            title: 'Career Guide',
            description: 'Explore career paths',
            onTap: _openCareerGuide,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // SEARCH
  // ---------------------------------------------------------

  Widget _buildSearch({bool compact = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 14 : 18,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value.trim();
          });
        },
        decoration: InputDecoration(
          hintText: 'Search your conversations',
          hintStyle: const TextStyle(fontSize: 12),
          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 19,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  onPressed: _clearSearch,
                  icon: const Icon(
                    Icons.close,
                    size: 17,
                  ),
                )
              : null,
          filled: true,
          fillColor: Colors.white,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: primaryGreen,
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // CHAT HISTORY
  // ---------------------------------------------------------

  Widget _buildHistoryList(
    List<ChatModel> chats, {
    bool compact = false,
    bool closeDrawer = false,
  }) {
    final query = _searchQuery.toLowerCase();

    final filtered = chats.where((chat) {
      return chat.title.toLowerCase().contains(query) ||
          chat.lastMessage.toLowerCase().contains(query);
    }).toList();

    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          _searchQuery.isEmpty
              ? 'Your conversations will appear here.'
              : 'No matching conversations.',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 11,
          ),
        ),
      );
    }

    return Column(
      children: filtered.take(compact ? 20 : 8).map((chat) {
        final isSelected = _selectedConversationId == chat.id;

        return ListTile(
          dense: true,
          visualDensity: const VisualDensity(
            vertical: -2,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: compact ? 13 : 20,
          ),
          leading: Icon(
            Icons.chat_bubble_outline_rounded,
            color: isSelected ? primaryGreen : Colors.grey,
            size: 18,
          ),
          title: Text(
            chat.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              color: isSelected ? darkGreen : Colors.black87,
            ),
          ),
          subtitle: chat.lastMessage.isEmpty
              ? null
              : Text(
                  chat.lastMessage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10),
                ),
          selected: isSelected,
          selectedTileColor: const Color(0xFFE8F3EC),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          onTap: () {
            _openConversation(chat);

            if (closeDrawer) {
              Navigator.pop(context);
            }
          },
        );
      }).toList(),
    );
  }

  Widget _buildHistory({
    bool compact = false,
    bool closeDrawer = false,
  }) {
    return StreamBuilder<List<ChatModel>>(
      stream: _conversationsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(18),
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: primaryGreen,
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Unable to load conversations.',
              style: TextStyle(fontSize: 11),
            ),
          );
        }

        return _buildHistoryList(
          snapshot.data ?? [],
          compact: compact,
          closeDrawer: closeDrawer,
        );
      },
    );
  }

  // ---------------------------------------------------------
  // DESKTOP SIDEBAR TOOL ROWS
  // ---------------------------------------------------------

  Widget _buildSidebarTool({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color color = primaryGreen,
    bool closeDrawer = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 3,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(11),
        child: InkWell(
          onTap: () {
            if (closeDrawer) {
              Navigator.pop(context);
            }
            onTap();
          },
          borderRadius: BorderRadius.circular(11),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            child: Row(
              children: [
                Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 19,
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
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: darkGreen,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.grey.shade400,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // COMPLETE SIDEBAR
  // ---------------------------------------------------------

  Widget _buildSidebar({
    bool mobileDrawer = false,
  }) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(showBackButton: !mobileDrawer),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isCreatingChat
                    ? null
                    : () {
                        if (mobileDrawer) {
                          Navigator.pop(context);
                        }
                        _newChat();
                      },
                icon: const Icon(
                  Icons.add,
                  size: 19,
                ),
                label: const Text('New Chat'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 17),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
            ),
            child: Text(
              'AI TOOLS',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: Colors.grey.shade600,
              ),
            ),
          ),

          const SizedBox(height: 8),

          _buildSidebarTool(
            icon: Icons.fact_check_rounded,
            title: 'KCSE Evaluator',
            subtitle: 'Check your qualifications',
            color: accentGold,
            closeDrawer: mobileDrawer,
            onTap: _openEvaluator,
          ),

          _buildSidebarTool(
            icon: Icons.menu_book_rounded,
            title: 'Course Finder',
            subtitle: 'Discover DeKUT programmes',
            closeDrawer: mobileDrawer,
            onTap: _openCourseFinder,
          ),

          _buildSidebarTool(
            icon: Icons.assignment_outlined,
            title: 'Application Guide',
            subtitle: 'Understand how to apply',
            closeDrawer: mobileDrawer,
            onTap: _openApplicationGuide,
          ),

          _buildSidebarTool(
            icon: Icons.work_outline_rounded,
            title: 'Career Guide',
            subtitle: 'Explore career opportunities',
            closeDrawer: mobileDrawer,
            onTap: _openCareerGuide,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 13,
            ),
            child: Divider(height: 1),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(
              18,
              0,
              18,
              10,
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'CHAT HISTORY',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      color: Colors.grey,
                    ),
                  ),
                ),
                Icon(
                  Icons.history_rounded,
                  size: 17,
                  color: Colors.grey.shade500,
                ),
              ],
            ),
          ),

          _buildSearch(compact: true),

          const SizedBox(height: 7),

          Expanded(
            child: SingleChildScrollView(
              child: _buildHistory(
                compact: true,
                closeDrawer: mobileDrawer,
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F9F8),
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
                  size: 18,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'DeKUT Admissions & Academic Guide',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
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

  // ---------------------------------------------------------
  // DESKTOP WELCOME CHAT AREA
  // ---------------------------------------------------------

  Widget _buildDesktopWelcomePanel() {
    return Container(
      color: pageBackground,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 760,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 48,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildWelcome(),
                const SizedBox(height: 16),
                _buildComposer(),
                const SizedBox(height: 12),
                _buildSuggestions(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // MOBILE HOME SCREEN
  // ---------------------------------------------------------

  Widget _buildMobileHome() {
    return Scaffold(
      backgroundColor: pageBackground,
      drawer: Drawer(
        width: 310,
        child: SafeArea(
          child: _buildSidebar(
            mobileDrawer: true,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(showMenu: true, showBackButton: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(
                  bottom: 25,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWelcome(),
                    _buildComposer(),
                    _buildSuggestions(),
                    _buildSectionTitle('Explore with AI'),
                    _buildMobileTools(),
                    _buildSectionTitle(
                      'Recent conversations',
                      trailing: TextButton(
                        onPressed: _clearSearch,
                        child: const Text(
                          'Clear search',
                          style: TextStyle(
                            fontSize: 11,
                            color: primaryGreen,
                          ),
                        ),
                      ),
                    ),
                    _buildSearch(),
                    const SizedBox(height: 8),
                    _buildHistory(),
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        'DeKUT Admissions & Academic Guide',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // MOBILE CHAT SCREEN
  // ---------------------------------------------------------

  Widget _buildMobileChat() {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(
        width: 310,
        child: SafeArea(
          child: _buildSidebar(
            mobileDrawer: true,
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: darkGreen,
        elevation: 0,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          tooltip: 'Back to home',
          onPressed: _closeConversation,
          icon: const Icon(
            Icons.arrow_back_rounded,
          ),
        ),
        title: Text(
          _selectedConversationTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                tooltip: 'Open AI tools and chat history',
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: const Icon(
                  Icons.menu_rounded,
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'New chat',
            onPressed: () => _newChat(),
            icon: const Icon(
              Icons.add,
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: _buildChatPanel(),
      ),
    );
  }

  // ---------------------------------------------------------
  // CHAT PANEL
  // ---------------------------------------------------------

  Widget _buildChatPanel() {
    final conversationId = _selectedConversationId;
    if (conversationId == null) {
      return const SizedBox.shrink();
    }

    return AiChatScreen(
      key: ValueKey(conversationId),
      conversationId: conversationId,
      conversationTitle: _selectedConversationTitle,
      initialQuestion: _selectedInitialQuestion,
    );
  }

  // ---------------------------------------------------------
  // DESKTOP WORKSPACE
  // ---------------------------------------------------------

  Widget _buildDesktopWorkspace() {
    return Scaffold(
      backgroundColor: pageBackground,
      body: SafeArea(
        child: Row(
          children: [
            SizedBox(
              width: 310,
              child: _buildSidebar(),
            ),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: Colors.grey.shade200,
            ),
            Expanded(
              child: _selectedConversationId == null
                  ? _buildDesktopWelcomePanel()
                  : _buildChatPanel(),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // MAIN RESPONSIVE BUILD
  // ---------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        final user = authSnapshot.data ?? FirebaseAuth.instance.currentUser;

        if (authSnapshot.connectionState == ConnectionState.waiting &&
            user == null) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: primaryGreen,
              ),
            ),
          );
        }

        if (user == null) {
          return const Scaffold(
            backgroundColor: pageBackground,
            body: Center(
              child: Text(
                'Please sign in to access DeKUT AI.',
              ),
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 850;

            if (isMobile) {
              return _selectedConversationId == null
                  ? _buildMobileHome()
                  : _buildMobileChat();
            }

            return _buildDesktopWorkspace();
          },
        );
      },
    );
  }
}