import 'dart:async';
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/submission_service.dart';

class HomeScreen extends StatefulWidget {
  /// Bottom-nav index: 1 = Schools, 2 = Institutes, 3 = Short Courses, 4 = FAQs.
  final ValueChanged<int>? onNavigate;
  final VoidCallback? onOpenAiGuide;

  const HomeScreen({super.key, this.onNavigate, this.onOpenAiGuide});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _TourItem {
  final String title;
  final String image;
  final IconData icon;
  final int tabIndex;

  const _TourItem(this.title, this.image, this.icon, this.tabIndex);
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color green = Color(0xFF006837);
  static const Color darkGreen = Color(0xFF003D25);
  static const Color gold = Color(0xFFD4AC45);
  static const double _maxContentWidth = 1100;

  // ---------------------------------------------------------------------------
  // CONTENT: swap any image URL for your own DeKUT photo.
  // If an image fails to load, a green card with the icon shows instead.
  // ---------------------------------------------------------------------------

  static const String _u = 'https://images.unsplash.com/photo-';

  static const List<_TourItem> _schools = [
    _TourItem('Computer Science & IT',
        '${_u}1517694712202-14dd9538aa97?auto=format&fit=crop&w=800&q=80',
        Icons.code_rounded, 1),
    _TourItem('Engineering',
        '${_u}1581091226825-a6a2a5aee158?auto=format&fit=crop&w=800&q=80',
        Icons.precision_manufacturing_outlined, 1),
    _TourItem('Science',
        '${_u}1532094349884-543bc11b234d?auto=format&fit=crop&w=800&q=80',
        Icons.science_outlined, 1),
    _TourItem('Business & Economics',
        '${_u}1454165804606-c3d57bc86b40?auto=format&fit=crop&w=800&q=80',
        Icons.bar_chart_rounded, 1),
  ];

  static const List<_TourItem> _institutes = [
    _TourItem('Technical & Professional Studies',
        '${_u}1581092918056-0c4c3acd3789?auto=format&fit=crop&w=800&q=80',
        Icons.build_outlined, 2),
    _TourItem('Geomatics, GIS & Remote Sensing',
        '${_u}1469474968028-56623f02e42e?auto=format&fit=crop&w=800&q=80',
        Icons.map_outlined, 2),
    _TourItem('Tourism & Hospitality',
        '${_u}1566073771259-6a8506099945?auto=format&fit=crop&w=800&q=80',
        Icons.hotel_outlined, 2),
    _TourItem('Food Bio-Resources Technology',
        '${_u}1500382017468-9049fed747ef?auto=format&fit=crop&w=800&q=80',
        Icons.agriculture_outlined, 2),
    _TourItem('Criminology, Forensics & Security',
        '${_u}1589829545856-d10d557cf95f?auto=format&fit=crop&w=800&q=80',
        Icons.shield_outlined, 2),
  ];

  static const String _shortCoursesImage =
      '${_u}1434030216411-0b793f4b4173?auto=format&fit=crop&w=1400&q=80';
  static const String _campusImage =
      '${_u}1564981797816-1043664bf78d?auto=format&fit=crop&w=1400&q=80';

  final List<Map<String, String>> _slides = [
    {
      'title': 'Discover your future.',
      'subtitle': 'Build what matters.',
      'description':
          'Explore programmes, campus life and opportunities at DeKUT.',
      'image':
          '${_u}1562774053-701939374585?auto=format&fit=crop&w=1800&q=85',
    },
    {
      'title': 'Think beyond.',
      'subtitle': 'Create possibilities.',
      'description':
          'Where knowledge meets innovation, creativity and real-world impact.',
      'image':
          '${_u}1497366216548-37526070297c?auto=format&fit=crop&w=1800&q=85',
    },
    {
      'title': 'Your journey.',
      'subtitle': 'Starts here.',
      'description':
          'Take the next step towards a future shaped by technology and innovation.',
      'image':
          '${_u}1523050854058-8df90110c9f1?auto=format&fit=crop&w=1800&q=85',
    },
  ];

  // ---------------------------------------------------------------------------
  // STATE
  // ---------------------------------------------------------------------------

  final PageController _heroController = PageController();
  int _currentSlide = 0;
  Timer? _carouselTimer;

  @override
  void initState() {
    super.initState();
    _startCarousel();
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _heroController.dispose();
    super.dispose();
  }

  void _startCarousel() {
    _carouselTimer?.cancel();
    _carouselTimer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!_heroController.hasClients) return;
      _heroController.animateToPage(
        (_currentSlide + 1) % _slides.length,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    });
  }

  void _pauseCarousel() => _carouselTimer?.cancel();

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _goToTab(int index) {
    if (widget.onNavigate != null) {
      widget.onNavigate!(index);
    } else {
      _openUrl('https://www.dkut.ac.ke/');
    }
  }

  void _snack(String message, {bool success = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: success ? green : null),
    );
  }

  // ---------------------------------------------------------------------------
  // THEME HELPERS
  // ---------------------------------------------------------------------------

  bool get _dark => Theme.of(context).brightness == Brightness.dark;
  Color get _title => _dark ? Colors.white : darkGreen;
  Color get _body => _dark ? Colors.white70 : Colors.grey.shade700;
  Color get _accent => _dark ? const Color(0xFF18A866) : green;

  ButtonStyle get _goldButton => ElevatedButton.styleFrom(
        backgroundColor: gold,
        foregroundColor: darkGreen,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
      );

  ButtonStyle _outlineButton(Color color, Color borderColor) =>
      OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: borderColor, width: 1.4),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      );

  Widget _constrained({required Widget child, EdgeInsets? padding}) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxContentWidth),
        child: Padding(
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 20),
          child: child,
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, {String? actionLabel, int? actionTab}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 12, 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: _title,
                fontSize: 26,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
              ),
            ),
          ),
          if (actionLabel != null)
            TextButton(
              onPressed: () => _goToTab(actionTab!),
              child: Text(
                actionLabel,
                style: TextStyle(color: _accent, fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // PICTURE CARD (used everywhere)
  // ---------------------------------------------------------------------------

  Widget _pictureCard({
    required String title,
    required String image,
    required IconData icon,
    required VoidCallback onTap,
    String? subtitle,
    double? width,
    double? height,
    double titleSize = 17,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Fallback shown while loading or if the image fails.
            DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [darkGreen, green],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Icon(icon,
                    size: 48, color: Colors.white.withValues(alpha: 0.35)),
              ),
            ),
            Image.network(
              image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.78),
                  ],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: gold,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, size: 18, color: darkGreen),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: titleSize,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 13.5),
                    ),
                  ],
                ],
              ),
            ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: onTap),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Horizontally swipeable row of picture cards (mouse drag works on web).
  Widget _cardRow(List<_TourItem> items, {double w = 230, double h = 290}) {
    return SizedBox(
      height: h,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
        ),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 14),
          itemBuilder: (_, i) => _pictureCard(
            title: items[i].title,
            image: items[i].image,
            icon: items[i].icon,
            width: w,
            onTap: () => _goToTab(items[i].tabIndex),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // FORMS
  // ---------------------------------------------------------------------------

  String? _required(String? v) =>
      v == null || v.trim().isEmpty ? 'Required' : null;

  Widget _field(TextEditingController c, String label,
      {String? hint,
      String? Function(String?)? validator,
      TextInputType? keyboard,
      int maxLines = 1}) {
    return TextFormField(
      controller: c,
      keyboardType: keyboard,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(labelText: label, hintText: hint),
    );
  }

  Future<void> _showCampusVisitForm() async {
    final formKey = GlobalKey<FormState>();
    final institution = TextEditingController();
    final students = TextEditingController();
    final reason = TextEditingController();
    DateTime? date;

    await showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Plan a campus visit',
              style: TextStyle(color: _title, fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 450,
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _field(institution, 'School / Institution',
                        hint: 'Enter institution name', validator: _required),
                    const SizedBox(height: 16),
                    _field(students, 'Number of visitors',
                        hint: 'Expected number of students',
                        keyboard: TextInputType.number, validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Required';
                      final n = int.tryParse(v.trim());
                      return n == null || n <= 0 ? 'Enter a valid number' : null;
                    }),
                    const SizedBox(height: 16),
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: dialogContext,
                          initialDate:
                              DateTime.now().add(const Duration(days: 7)),
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) {
                          setDialogState(() => date = picked);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: _dark
                                  ? const Color(0xFF1A3125)
                                  : Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_month, color: _accent),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                date == null
                                    ? 'Select preferred visit date'
                                    : 'Preferred date: '
                                        '${date!.day.toString().padLeft(2, '0')}/'
                                        '${date!.month.toString().padLeft(2, '0')}/'
                                        '${date!.year}',
                                style: TextStyle(
                                    color: date == null ? _body : _title),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _field(reason, 'Additional information',
                        hint: 'Optional', maxLines: 3),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                if (date == null) {
                  _snack('Please select a preferred visit date.');
                  return;
                }
                Navigator.pop(dialogContext);
                try {
                  await SubmissionService.submitCampusVisit(
                    institutionName: institution.text.trim(),
                    studentCount: int.parse(students.text.trim()),
                    visitDate: date!,
                    reason: reason.text.trim(),
                  );
                  _snack('Campus visit request submitted!', success: true);
                } catch (e) {
                  _snack('Unable to submit request: $e');
                }
              },
              child: const Text('Submit request'),
            ),
          ],
        ),
      ),
    );

    institution.dispose();
    students.dispose();
    reason.dispose();
  }

  Future<void> _showEnquiryForm() async {
    final formKey = GlobalKey<FormState>();
    final name = TextEditingController();
    final email = TextEditingController();
    final phone = TextEditingController();
    final subject = TextEditingController();
    final message = TextEditingController();
    String category = 'Admissions';

    await showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Get in touch',
              style: TextStyle(color: _title, fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 450,
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _field(name, 'Full name', validator: _required),
                    const SizedBox(height: 14),
                    _field(email, 'Email address',
                        keyboard: TextInputType.emailAddress, validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Required';
                      return v.contains('@') ? null : 'Enter a valid email';
                    }),
                    const SizedBox(height: 14),
                    _field(phone, 'Phone number (optional)',
                        keyboard: TextInputType.phone),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                        initialValue: category,
                      decoration:
                          const InputDecoration(labelText: 'Enquiry category'),
                      items: const [
                        'Admissions',
                        'Programmes',
                        'Campus Visit',
                        'Student Life',
                        'Other',
                      ]
                          .map((e) =>
                              DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setDialogState(() => category = v);
                      },
                    ),
                    const SizedBox(height: 14),
                    _field(subject, 'Subject', validator: _required),
                    const SizedBox(height: 14),
                    _field(message, 'Your message',
                        maxLines: 4, validator: _required),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                Navigator.pop(dialogContext);
                try {
                  await SubmissionService.submitEnquiry(
                    fullName: name.text.trim(),
                    email: email.text.trim(),
                    phone: phone.text.trim(),
                    category: category,
                    subject: subject.text.trim(),
                    message: message.text.trim(),
                  );
                  _snack('Your enquiry has been submitted.', success: true);
                } catch (e) {
                  _snack('Unable to submit enquiry: $e');
                }
              },
              child: const Text('Send enquiry'),
            ),
          ],
        ),
      ),
    );

    name.dispose();
    email.dispose();
    phone.dispose();
    subject.dispose();
    message.dispose();
  }

  // ---------------------------------------------------------------------------
  // PAGE
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHero(),
            const SizedBox(height: 36),
            _tourSection(
              'Our Schools',
              action: 'See all',
              tab: 1,
              child: _cardRow(_schools),
            ),
            _tourSection(
              'Specialised Institutes',
              action: 'See all',
              tab: 2,
              child: _cardRow(_institutes, w: 220, h: 270),
            ),
            _tourSection(
              'Short Courses',
              action: 'See all',
              tab: 3,
              child: _constrained(
                child: _pictureCard(
                  title: 'Learn. Grow. Advance.',
                  subtitle: 'Professional certifications in weeks',
                  image: _shortCoursesImage,
                  icon: Icons.workspace_premium_outlined,
                  height: 200,
                  titleSize: 22,
                  onTap: () => _goToTab(3),
                ),
              ),
            ),
            _tourSection(
              'Campus Life',
              child: _constrained(
                child: _pictureCard(
                  title: 'More than a university.',
                  subtitle: 'Discover life on campus',
                  image: _campusImage,
                  icon: Icons.location_city_outlined,
                  height: 240,
                  titleSize: 22,
                  onTap: () => _openUrl('https://www.dkut.ac.ke/'),
                ),
              ),
            ),
            _buildHelpBanner(),
            _buildFooter(),
            const SizedBox(height: 72), // keeps AI Guide button off the footer
          ],
        ),
      ),
    );
  }

  Widget _tourSection(String title,
      {String? action, int? tab, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionHeader(title, actionLabel: action, actionTab: tab),
              child,
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HERO
  // ---------------------------------------------------------------------------

  Widget _buildHero() {
    final size = MediaQuery.of(context).size;
    final double heroHeight =
    (size.height * 0.62).clamp(480.0, 640.0).toDouble();
    final headlineSize = size.width < 600 ? 34.0 : 48.0;
    final slide = _slides[_currentSlide];

    return SizedBox(
      height: heroHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Listener(
            onPointerDown: (_) => _pauseCarousel(),
            onPointerUp: (_) => _startCarousel(),
            onPointerCancel: (_) => _startCarousel(),
            child: PageView.builder(
              controller: _heroController,
              itemCount: _slides.length,
              onPageChanged: (i) => setState(() => _currentSlide = i),
              itemBuilder: (context, index) => Stack(
                fit: StackFit.expand,
                children: [
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [darkGreen, green],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Image.network(
                    _slides[index]['image']!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.25),
                    Colors.black.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.80),
                  ],
                  stops: const [0.0, 0.35, 1.0],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: _constrained(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: Column(
                      key: ValueKey(_currentSlide),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          slide['title']!,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: headlineSize,
                            fontWeight: FontWeight.w300,
                            height: 1.1,
                          ),
                        ),
                        Text(
                          slide['subtitle']!,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: headlineSize,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 460),
                          child: Text(
                            slide['description']!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                              height: 1.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      ElevatedButton(
                        onPressed: () => _goToTab(1),
                        style: _goldButton,
                        child: const Text('Explore DeKUT'),
                      ),
                      OutlinedButton(
                        onPressed: _showCampusVisitForm,
                        style: _outlineButton(Colors.white, Colors.white70),
                        child: const Text('Plan a visit'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: List.generate(_slides.length, (i) {
                      final selected = i == _currentSlide;
                      return GestureDetector(
                        onTap: () => _heroController.animateToPage(
                          i,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        ),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 6),
                          width: selected ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: selected ? gold : Colors.white54,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HELP BANNER + FOOTER
  // ---------------------------------------------------------------------------

  Widget _buildHelpBanner() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 36),
      child: _constrained(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [darkGreen, green],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Not sure where to start?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton.icon(
                    onPressed: widget.onOpenAiGuide,
                    style: _goldButton,
                    icon: const Icon(Icons.smart_toy_rounded, size: 20),
                    label: const Text('Ask AI Guide'),
                  ),
                  OutlinedButton(
                    onPressed: _showEnquiryForm,
                    style: _outlineButton(Colors.white, Colors.white54),
                    child: const Text('Send an enquiry'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


Widget _buildFooter() {
  return Container(
    width: double.infinity,
        color: const Color(0xFF002B1A),
    padding: const EdgeInsets.symmetric(vertical: 24),
    decoration: BoxDecoration(
      color: _dark ? const Color(0xFF0F1A13) : Colors.grey.shade100,
    ),
    child: _constrained(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dedan Kimathi University of Technology',
            style: TextStyle(
              color: _dark ? Colors.white : Colors.black87,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 4,
            children: [
              TextButton(
                onPressed: () => _openUrl('https://www.dkut.ac.ke/'),
                child: Text(
                  'Official website',
                  style: TextStyle(
                    color: _dark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
              TextButton(
                onPressed: _showEnquiryForm,
                child: Text(
                  'Contact us',
                  style: TextStyle(
                    color: _dark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _goToTab(4),
                child: Text(
                  'FAQs',
                  style: TextStyle(
                    color: _dark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
            ],
          ),
          Divider(
            color: _dark ? Colors.white12 : Colors.black12,
          ),
          Text(
            '© ${DateTime.now().year} DeKUT Marketing Plus',
            style: TextStyle(
              color: _dark ? Colors.white54 : Colors.black54,
              fontSize: 12,
            ),
          ),
        ],
      ),
    ),
  );
}
}