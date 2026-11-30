import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FAQsScreen extends StatefulWidget {
  final VoidCallback? onSendInquiry;

  const FAQsScreen({super.key, this.onSendInquiry});

  @override
  State<FAQsScreen> createState() => _FAQsScreenState();
}

class _FAQsScreenState extends State<FAQsScreen> {
  static const Color _forestGreen = Color(0xFF005A2B);
  static const Color _primaryGreen = Color(0xFF006837);
  static const Color _gold = Color(0xFFD4AF37);
  static const Color _blue = Color(0xFF1E88E5);

  String _searchQuery = '';
  String _selectedTopic = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List _topics = const [
    'All',
    'Admissions',
    'Academics & Courses',
    'Campus & Location',
    'Accommodation',
    'Fees & Aid',
  ];

  final List _faqs = const [
    {
      'topic': 'Campus & Location',
      'icon': Icons.account_balance_outlined,
      'question': 'Is DeKUT a private or public university?',
      'answer':
          'Dedan Kimathi University of Technology (DeKUT) is a chartered, public, coeducational technological university in Kenya. It was the first university in Kenya to be chartered under the Universities Act of 2012 and the eighth public university established in the country.',
      'actionLabel': 'Visit Official DeKUT Website',
      'actionUrl': 'https://www.dkut.ac.ke/',
    },
    {
      'topic': 'Campus & Location',
      'icon': Icons.location_on_outlined,
      'question': 'Where is Dedan Kimathi University located?',
      'answer':
          'The Main Campus is located 6 km from Nyeri town along the Nyeri–Nyahururu (Mweiga) highway, approximately 160 km north of Nairobi City. DeKUT also operates a Nairobi Campus for selected executive and postgraduate programmes.',
      'actionLabel': 'Explore DeKUT Campuses',
      'actionUrl': 'https://www.dkut.ac.ke/',
    },
    {
      'topic': 'Admissions',
      'icon': Icons.assignment_turned_in_outlined,
      'question': 'How do I apply for undergraduate and other programmes?',
      'answer':
          'Government-sponsored students apply through KUCCPS during the placement/revision window. Self-sponsored applicants can apply directly online via the official DeKUT Online Application Portal (onlineapplications.dkut.ac.ke) or download the form and submit it to the Registrar (Academic Affairs & Research), P.O. Box 657-10100, Nyeri.',
      'actionLabel': 'Open Online Application Portal',
      'actionUrl': 'https://onlineapplications.dkut.ac.ke/',
    },
    {
      'topic': 'Admissions',
      'icon': Icons.mark_email_read_outlined,
      'question': 'How do I check my application status?',
      'answer':
          'Once your application is reviewed, you will receive an official notification via email or SMS from the Admissions Office regarding your admission status and next steps.',
      'actionLabel': 'Admissions & Records Info',
      'actionUrl': 'https://www.dkut.ac.ke/index.php/admissions-and-records',
    },
    {
      'topic': 'Admissions',
      'icon': Icons.format_list_numbered_rounded,
      'question': 'Can I apply for more than one programme?',
      'answer':
          'Yes, depending on the course type. You may apply for up to two programmes, which are evaluated sequentially in the order listed on your application form.',
    },
    {
      'topic': 'Admissions',
      'icon': Icons.calendar_month_outlined,
      'question': 'When are the main intake periods at DeKUT?',
      'answer':
          'DeKUT runs intakes in September, January, and May depending on the programme level (Diploma, Undergraduate, Postgraduate, and Professional Short Courses).',
    },
    {
      'topic': 'Academics & Courses',
      'icon': Icons.swap_horiz_rounded,
      'question': 'Can I change my course after joining DeKUT?',
      'answer':
          'Yes. Inter-school or inter-departmental course transfers are open during the first three weeks of Semester 1 in your first year, subject to meeting the minimum cut-off points and subject requirements for the target programme. Start by consulting your Department Office or Academic Advisor.',
    },
    {
      'topic': 'Academics & Courses',
      'icon': Icons.pause_circle_outline_rounded,
      'question': 'Can I defer my studies, and how do I get re-admitted?',
      'answer':
          'Yes, deferment (academic leave) can be granted once you are admitted to a programme. Write a formal letter requesting deferment to the Registrar (Academic Affairs & Research) through the Dean or Director of your School/Institute. To resume, submit a formal re-admission letter through the same channel.',
    },
    {
      'topic': 'Academics & Courses',
      'icon': Icons.work_outline_rounded,
      'question': 'How do students secure industrial attachments or internships?',
      'answer':
          'Students apply to ministries, state agencies, research institutions, or private organizations offering attachments in their field. Your Chairman of Department (CoD) issues an official introductory letter and insurance cover details to facilitate your placement.',
    },
    {
      'topic': 'Accommodation',
      'icon': Icons.apartment_outlined,
      'question': 'Are accommodation facilities available on campus?',
      'answer':
          'DeKUT has limited internal hostels on campus allocated at affordable rates (with priority given to first-year and vulnerable students). In addition, there are numerous university-vetted and accredited private hostels right around the campus.',
    },
    {
      'topic': 'Fees & Aid',
      'icon': Icons.account_balance_wallet_outlined,
      'question': 'Does DeKUT offer financial aid, bursaries, or scholarships?',
      'answer':
          'Yes. Kenyan students can apply for Higher Education Financing (HEF/HELB) loans and government scholarships. DeKUT also runs internal University & DeKUTSO bursary funds as well as on-campus Work-Study opportunities for needy students.',
    },
    {
      'topic': 'Fees & Aid',
      'icon': Icons.payments_outlined,
      'question': 'How are tuition and university fees paid?',
      'answer':
          'All university fee payments are processed digitally through the eCitizen Payment Platform (Government PayBill 222222) using the payment reference generated on the DeKUT student portal. Personal cheques and cash payments at offices are not accepted.',
    },
    {
      'topic': 'Campus & Location',
      'icon': Icons.tour_outlined,
      'question': 'How can I schedule a physical campus visit or school tour?',
      'answer':
          'You can book a guided campus visit directly using the "Book a Campus Visit" button on the Home screen, or contact the Marketing & Public Relations Office (0713 123 021 / 0709 202 901).',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  List _getFilteredFaqs() {
    final query = _searchQuery.trim().toLowerCase();
    return _faqs.where((item) {
      final faq = item as Map;
      final topicMatch =
          _selectedTopic == 'All' || faq['topic'] == _selectedTopic;
      if (!topicMatch) return false;
      if (query.isEmpty) return true;
      final q = faq['question'].toString().toLowerCase();
      final a = faq['answer'].toString().toLowerCase();
      final t = faq['topic'].toString().toLowerCase();
      return q.contains(query) || a.contains(query) || t.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final visibleFaqs = _getFilteredFaqs();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ADMISSIONS & CAMPUS GUIDE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    color: _gold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Frequently Asked Questions',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: _forestGreen,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Complete guide to DeKUT admissions, course transfers, hostels, fee payment, and campus life.',
                  style: TextStyle(fontSize: 13.5, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 16),

                // Search & Topic Chips Card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText:
                              'Search questions (e.g., KUCCPS, transfer, defer, hostels, HELB)...',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14,
                          ),
                          prefixIcon:
                              const Icon(Icons.search, color: _primaryGreen),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(
                                    Icons.clear,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _searchController.clear();
                                      _searchQuery = '';
                                    });
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: const Color(0xFFF0F7F2),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 0,
                            horizontal: 16,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              color: Color(0xFFC8E6C9),
                              width: 1.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              color: _primaryGreen,
                              width: 2,
                            ),
                          ),
                        ),
                        onChanged: (val) {
                          setState(() {
                            _searchQuery = val;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: _topics.map((topic) {
                            final label = topic.toString();
                            final selected = _selectedTopic == label;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(label),
                                selected: selected,
                                onSelected: (_) =>
                                    setState(() => _selectedTopic = label),
                                selectedColor: _primaryGreen,
                                backgroundColor: const Color(0xFFF4F7F5),
                                labelStyle: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: selected
                                      ? Colors.white
                                      : const Color(0xFF1B3B2B),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // FAQ Accordion List
                if (visibleFaqs.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 44),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.help_outline_rounded,
                          size: 56,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'No questions match "$_searchQuery"',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: visibleFaqs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final faq = visibleFaqs[index] as Map;
                      final String? actionUrl = faq['actionUrl']?.toString();
                      final String? actionLabel =
                          faq['actionLabel']?.toString();

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: _primaryGreen.withValues(alpha: 0.07),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(
                            color: _primaryGreen.withValues(alpha: 0.14),
                            width: 1,
                          ),
                        ),
                        child: Theme(
                          data: Theme.of(context)
                              .copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            key: Key(
                              '${faq['question']}_$_searchQuery$_selectedTopic',
                            ),
                            initiallyExpanded:
                                index == 0 || _searchQuery.isNotEmpty,
                            leading: CircleAvatar(
                              radius: 18,
                              backgroundColor:
                                  _primaryGreen.withValues(alpha: 0.1),
                              child: Icon(
                                (faq['icon'] as IconData?) ??
                                    Icons.help_outline_rounded,
                                color: _primaryGreen,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              faq['question'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xFF1B3B2B),
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(
                                faq['topic'].toString(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _primaryGreen,
                                ),
                              ),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  18,
                                  0,
                                  18,
                                  16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Divider(height: 12),
                                    const SizedBox(height: 4),
                                    Text(
                                      faq['answer'].toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey.shade800,
                                        height: 1.5,
                                      ),
                                    ),
                                    if (actionUrl != null &&
                                        actionLabel != null) ...[
                                      const SizedBox(height: 12),
                                      OutlinedButton.icon(
                                        onPressed: () => _openUrl(actionUrl),
                                        icon: const Icon(
                                          Icons.open_in_new,
                                          size: 15,
                                          color: _blue,
                                        ),
                                        label: Text(
                                          actionLabel,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            color: _blue,
                                          ),
                                        ),
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(
                                            color:
                                                _blue.withValues(alpha: 0.35),
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                const SizedBox(height: 18),

                // Admissions Support Banner -> Opens HomeScreen Send Inquiry Dialog
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_forestGreen, _primaryGreen],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryGreen.withValues(alpha: 0.18),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: widget.onSendInquiry,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.support_agent_rounded,
                                color: _gold,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Still have a question?',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(height: 3),
                                  Text(
                                    'Tap to send an inquiry directly to the DeKUT Admissions & Marketing Office.',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: _gold,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Send Inquiry',
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 14,
                                    color: Colors.black87,
                                  ),
                                ],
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
          ),
        ),
      ),
    );
  }
}