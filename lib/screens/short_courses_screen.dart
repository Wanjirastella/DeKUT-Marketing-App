import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ShortCoursesScreen extends StatefulWidget {
  const ShortCoursesScreen({super.key});

  @override
  State<ShortCoursesScreen> createState() => _ShortCoursesScreenState();
}

class _ShortCoursesScreenState extends State<ShortCoursesScreen> {
  static const Color _forestGreen = Color(0xFF005A2B);
  static const Color _primaryGreen = Color(0xFF006837);
  static const Color _emerald = Color(0xFF10B981);
  static const Color _gold = Color(0xFFD4AF37);
  static const Color _blue = Color(0xFF1E88E5);

  String _selectedCategory = 'All';

  final List _categories = const [
    'All',
    'Engineering & Automation',
    'Computing & AI',
    'Networking & IT Security',
    'Agriculture & Bio-Resources',
    'Green Energy',
    'Networking & Cloud',
  ];

  final List _highlightPhotos = const [
    {
      'image': 'assets/images/siemens1.jpg',
      'caption': 'Siemens Mechatronics & Industrial Automation Labs',
      'alignment': Alignment.center,
    },
    {
      'image': 'assets/images/siemens2.jpg',
      'caption': 'Hands-On PLC & Control Systems Training',
      'alignment': Alignment.center,
    },
    {
      'image': 'assets/images/siemens3.jpg',
      'caption': 'Industry-Aligned Practical Certifications',
      'alignment': Alignment.center,
    },
    {
      'image': 'assets/images/why_practical.jpg',
      'caption': 'Applied Workshops & Short Bootcamps',
      'alignment': Alignment(0, -0.2),
    },
  ];

  final List _shortCourses = const [
    {
      'title': 'Siemens Mechatronics Systems Certification',
      'category': 'Engineering & Automation',
      'duration': '3 Months (On-Campus / Lab)',
      'url': 'https://siemens.dkut.ac.ke/',
      'accent': _primaryGreen,
    },
    {
      'title': 'Data Science & Machine Learning Boot Camp',
      'category': 'Computing & AI',
      'duration': '8 Weeks (Hybrid)',
      'url': 'https://cedrecs.dkut.ac.ke/programmes.php',
      'accent': _blue,
    },
    {
      'title': 'CCNA (Cisco Certified Network Associate)',
      'category': 'Networking & IT Security',
      'duration': '4 Months (Evening / Weekend)',
      'url': 'https://cedrecs.dkut.ac.ke/programmes.php',
      'accent': const Color(0xFF8E24AA),
    },
    {
      'title': 'Coffee Processing & Quality Control',
      'category': 'Agriculture & Bio-Resources',
      'duration': '2 Weeks (Practical Workshops)',
      'url': 'https://ifbt.dkut.ac.ke/',
      'accent': _emerald,
    },
    {
      'title': 'Renewable Energy & Solar PV Installation',
      'category': 'Green Energy',
      'duration': '1 Month (On-Campus Hands-on)',
      'url': 'https://itps.dkut.ac.ke/programmes/',
      'accent': _gold,
    },
    {
      'title': 'Huawei Certified ICT Associate (HCIA)',
      'category': 'Networking & Cloud',
      'duration': '2 Months (Online / Hybrid)',
      'url': 'https://cedrecs.dkut.ac.ke/programmes.php',
      'accent': _blue,
    },
  ];

  Future<void> _openCourseUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  List _getFilteredCourses() {
    if (_selectedCategory == 'All') {
      return _shortCourses;
    }
    return _shortCourses
        .where((item) => (item as Map)['category'] == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final visibleCourses = _getFilteredCourses();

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
                  'PROFESSIONAL CERTIFICATION & TRAINING',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    color: _gold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Short Courses',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: _forestGreen,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Practical lab certifications, technical boot camps, and industry short programmes.',
                  style: TextStyle(fontSize: 13.5, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 16),

                // Interactive Photo Strip Card
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryGreen.withValues(alpha: 0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: _primaryGreen.withValues(alpha: 0.14),
                      width: 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: _ShortCoursesPhotoStrip(photos: _highlightPhotos),
                  ),
                ),
                const SizedBox(height: 14),

                // Category Filter Chips
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((cat) {
                        final label = cat.toString();
                        final selected = _selectedCategory == label;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(label),
                            selected: selected,
                            onSelected: (_) =>
                                setState(() => _selectedCategory = label),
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
                ),
                const SizedBox(height: 16),

                // Course Cards
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleCourses.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final course = visibleCourses[index] as Map;
                    final accent = (course['accent'] as Color?) ?? _primaryGreen;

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
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () =>
                              _openCourseUrl(course['url'].toString()),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: _gold.withValues(alpha: 0.18),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.workspace_premium_rounded,
                                    color: accent,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        course['title'].toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: Color(0xFF1B3B2B),
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        '${course['category']} • ${course['duration']}',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: _primaryGreen.withValues(alpha: 0.08),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.open_in_new,
                                    size: 15,
                                    color: _primaryGreen,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ShortCoursesPhotoStrip extends StatefulWidget {
  final List photos;

  const _ShortCoursesPhotoStrip({required this.photos});

  @override
  State<_ShortCoursesPhotoStrip> createState() =>
      _ShortCoursesPhotoStripState();
}

class _ShortCoursesPhotoStripState extends State<_ShortCoursesPhotoStrip> {
  static const Color _gold = Color(0xFFD4AF37);

  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    if (widget.photos.isEmpty) return;
    final next = index.clamp(0, widget.photos.length - 1);
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.photos.length;
    final activePhoto =
        count > 0 ? (widget.photos[_currentIndex] as Map) : const {};
    final activeCaption = (activePhoto['caption'] ?? '').toString();

    return SizedBox(
      height: 165,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (count > 0)
            PageView.builder(
              controller: _controller,
              itemCount: count,
              onPageChanged: (i) => setState(() => _currentIndex = i),
              itemBuilder: (context, i) {
                final photo = widget.photos[i] as Map;
                final align =
                    (photo['alignment'] as Alignment?) ?? Alignment.center;
                return Image.asset(
                  photo['image'].toString(),
                  fit: BoxFit.cover,
                  alignment: align,
                  errorBuilder: (_, __, ___) => const ColoredBox(
                    color: Color(0xFF006837),
                  ),
                );
              },
            )
          else
            const ColoredBox(color: Color(0xFF006837)),

          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.12),
                    Colors.black.withValues(alpha: 0.72),
                  ],
                ),
              ),
            ),
          ),

          if (count > 1) ...[
            Positioned(
              left: 8,
              top: 56,
              child: _CourseStripNavButton(
                icon: Icons.chevron_left_rounded,
                enabled: _currentIndex > 0,
                onTap: () => _goTo(_currentIndex - 1),
              ),
            ),
            Positioned(
              right: 8,
              top: 56,
              child: _CourseStripNavButton(
                icon: Icons.chevron_right_rounded,
                enabled: _currentIndex < count - 1,
                onTap: () => _goTo(_currentIndex + 1),
              ),
            ),
            Positioned(
              top: 10,
              right: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(count, (dotIndex) {
                    final active = dotIndex == _currentIndex;
                    return GestureDetector(
                      onTap: () => _goTo(dotIndex),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: active ? 14 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: active ? _gold : Colors.white60,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],

          Positioned(
            left: 14,
            right: 14,
            bottom: 12,
            child: Row(
              children: [
                const Icon(
                  Icons.photo_library_rounded,
                  color: _gold,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    activeCaption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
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
}

class _CourseStripNavButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _CourseStripNavButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: enabled ? 0.45 : 0.2),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: enabled ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Icon(
            icon,
            size: 20,
            color: enabled ? Colors.white : Colors.white38,
          ),
        ),
      ),
    );
  }
}