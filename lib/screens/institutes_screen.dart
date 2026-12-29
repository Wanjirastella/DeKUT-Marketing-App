import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class InstitutesScreen extends StatefulWidget {
  const InstitutesScreen({super.key});

  @override
  State<InstitutesScreen> createState() => _InstitutesScreenState();
}

class _InstitutesScreenState extends State<InstitutesScreen> {
  static const Color _forestGreen = Color(0xFF005A2B);
  static const Color _primaryGreen = Color(0xFF006837);
  static const Color _emerald = Color(0xFF10B981);
  static const Color _gold = Color(0xFFD4AF37);
  static const Color _blue = Color(0xFF1E88E5);

  final List _institutesData = [
    {
      'code': 'ITPS',
      'name': 'Institute of Technical & Professional Studies (ITPS)',
      'tagline':
          'Practical technical, Siemens industrial automation, security, leather, and electrical training.',
      'accent': _primaryGreen,
      'icon': Icons.build_circle_outlined,
      'photos': [
        {
          'image': 'assets/images/siemens1.jpg',
          'alignment': Alignment.center,
        },
        {
          'image': 'assets/images/siemens2.jpg',
          'alignment': Alignment.center,
        },
        {
          'image': 'assets/images/siemens3.jpg',
          'alignment': Alignment.center,
        },
        {
          'image': 'assets/images/why_practical.jpg',
          'alignment': Alignment(0, -0.2),
        },
      ],
      'postgrad': const [],
      'undergrad': const [],
      'diploma': [
        {
          'title': 'Diploma in Security Management',
          'url': 'https://itps.dkut.ac.ke/'
        },
        {
          'title': 'Diploma in Leather Technology',
          'url': 'https://itps.dkut.ac.ke/'
        },
        {
          'title': 'Certificate in Electrical Installation',
          'url': 'https://itps.dkut.ac.ke/'
        },
      ],
    },
    {
      'code': 'IGGReS',
      'name': 'Institute of Geomatics, GIS & Remote Sensing (IGGReS)',
      'tagline':
          'Geospatial mapping, remote sensing, and geomatics engineering.',
      'accent': _blue,
      'icon': Icons.map_outlined,
      'photos': [
        {
          'image': 'assets/images/tour_library.jpg',
          'alignment': Alignment.center,
        },
        {
          'image': 'assets/images/why_eco_campus.jpg',
          'alignment': Alignment.center,
        },
      ],
      'postgrad': [
        {
          'title': 'MSc. in Geospatial Information Systems & Remote Sensing',
          'url': 'https://iggres.dkut.ac.ke/'
        },
        {
          'title': 'PhD. in Geospatial Information Systems',
          'url': 'https://iggres.dkut.ac.ke/'
        },
      ],
      'undergrad': [
        {
          'title': 'BSc. in Geomatics Engineering & GIS',
          'url': 'https://iggres.dkut.ac.ke/'
        },
        {
          'title': 'BSc. in Geospatial Information Science & Remote Sensing',
          'url': 'https://iggres.dkut.ac.ke/'
        },
      ],
      'diploma': const [],
    },
    {
      'code': 'ITHM',
      'name': 'Institute of Tourism & Hospitality Management (ITHM)',
      'tagline':
          'Sustainable tourism operations, guest services, and hospitality leadership.',
      'accent': _gold,
      'icon': Icons.hotel_outlined,
      'photos': [
        {
          'image': 'assets/images/tour_student_spaces.jpg',
          'alignment': Alignment.center,
        },
        {
          'image': 'assets/images/why_student_life.jpg',
          'alignment': Alignment.center,
        },
      ],
      'postgrad': [
        {
          'title': 'MSc. in Sustainable Tourism & Hospitality Management',
          'url': 'https://ithm.dkut.ac.ke/'
        },
      ],
      'undergrad': [
        {
          'title': 'BSc. in Sustainable Tourism & Hospitality Management',
          'url': 'https://ithm.dkut.ac.ke/'
        },
      ],
      'diploma': [
        {
          'title': 'Diploma in Sustainable Tourism & Hospitality Management',
          'url': 'https://ithm.dkut.ac.ke/'
        },
      ],
    },
    {
      'code': 'IFBT',
      'name': 'Institute of Food Bio-Resources Technology (IFBT)',
      'tagline':
          'Food science, nutrition and dietetics, and coffee quality control.',
      'accent': _emerald,
      'icon': Icons.set_meal_outlined,
      'photos': [
        {
          'image': 'assets/images/tour_conservancy.jpg',
          'alignment': Alignment.center,
        },
        {
          'image': 'assets/images/why_eco_campus.jpg',
          'alignment': Alignment.center,
        },
      ],
      'postgrad': [
        {
          'title': 'MSc. in Food Science & Technology',
          'url': 'https://ifbt.dkut.ac.ke/'
        },
      ],
      'undergrad': [
        {
          'title': 'BSc. in Food Science and Technology',
          'url': 'https://ifbt.dkut.ac.ke/'
        },
        {
          'title': 'BSc. in Nutrition and Dietetics',
          'url': 'https://ifbt.dkut.ac.ke/'
        },
      ],
      'diploma': [
        {
          'title': 'Diploma in Coffee Technology & Quality Control',
          'url': 'https://ifbt.dkut.ac.ke/'
        },
      ],
    },
    {
      'code': 'ICFSS',
      'name': 'Institute of Criminology, Forensics & Security Studies (ICFSS)',
      'tagline':
          'Security management, forensic studies, and public safety.',
      'accent': const Color(0xFF8E24AA),
      'icon': Icons.local_police_outlined,
      'photos': [
        {
          'image': 'assets/images/tour_gate.jpg',
          'alignment': Alignment.center,
        },
      ],
      'postgrad': const [],
      'undergrad': [
        {
          'title': 'Bachelor of Science in Security Management',
          'url': 'https://icfss.dkut.ac.ke/'
        },
      ],
      'diploma': [
        {
          'title': 'Diploma in Security Management',
          'url': 'https://icfss.dkut.ac.ke/'
        },
      ],
    },
  ];

  Future<void> _openCourseUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  'SPECIALIZED CENTRES OF EXCELLENCE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    color: _gold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Specialized Institutes',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: _forestGreen,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Focused technical, geospatial, hospitality, food science, and security programmes.',
                  style: TextStyle(fontSize: 13.5, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 16),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _institutesData.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final institute = _institutesData[index] as Map;
                    final postgrad = institute['postgrad'] as List;
                    final undergrad = institute['undergrad'] as List;
                    final diploma = institute['diploma'] as List;
                    final photos = (institute['photos'] as List?) ?? const [];
                    final totalCourses =
                        postgrad.length + undergrad.length + diploma.length;
                    final accent = institute['accent'] as Color;

                    return Container(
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
                        child: Column(
                          children: [
                            _InstitutePhotoStrip(
                              photos: photos,
                              tagline: institute['tagline'].toString(),
                              icon: institute['icon'] as IconData,
                              accent: accent,
                              code: institute['code'].toString(),
                            ),
                            Theme(
                              data: Theme.of(context)
                                  .copyWith(dividerColor: Colors.transparent),
                              child: ExpansionTile(
                                title: Text(
                                  institute['name'].toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15.5,
                                    color: Color(0xFF1B3B2B),
                                  ),
                                ),
                                subtitle: Text(
                                  '$totalCourses Courses Available',
                                  style: const TextStyle(
                                    color: _primaryGreen,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                children: [
                                  if (postgrad.isNotEmpty)
                                    _buildLevelSection(
                                      'Postgraduate Programs',
                                      postgrad,
                                      _blue,
                                    ),
                                  if (undergrad.isNotEmpty)
                                    _buildLevelSection(
                                      'Undergraduate Programs',
                                      undergrad,
                                      _primaryGreen,
                                    ),
                                  if (diploma.isNotEmpty)
                                    _buildLevelSection(
                                      'Diploma & Certificate Programs',
                                      diploma,
                                      const Color(0xFFE65100),
                                    ),
                                ],
                              ),
                            ),
                          ],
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

  Widget _buildLevelSection(
    String title,
    List courses,
    Color badgeColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          color: badgeColor.withValues(alpha: 0.08),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 16,
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: badgeColor,
                ),
              ),
            ],
          ),
        ),
        ...courses.map((course) {
          final item = course as Map;
          return ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
            title: Text(
              item['title'].toString(),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            trailing: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: _primaryGreen.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.open_in_new,
                size: 14,
                color: _primaryGreen,
              ),
            ),
            onTap: () => _openCourseUrl(item['url'].toString()),
          );
        }),
      ],
    );
  }
}

class _InstitutePhotoStrip extends StatefulWidget {
  final List photos;
  final String tagline;
  final IconData icon;
  final Color accent;
  final String code;

  const _InstitutePhotoStrip({
    required this.photos,
    required this.tagline,
    required this.icon,
    required this.accent,
    required this.code,
  });

  @override
  State<_InstitutePhotoStrip> createState() => _InstitutePhotoStripState();
}

class _InstitutePhotoStripState extends State<_InstitutePhotoStrip> {
  static const Color _primaryGreen = Color(0xFF006837);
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

    return SizedBox(
      height: 148,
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
                final align = (photo['alignment'] as Alignment?) ??
                    Alignment.center;
                return Image.asset(
                  photo['image'].toString(),
                  fit: BoxFit.cover,
                  alignment: align,
                  errorBuilder: (_, __, ___) => ColoredBox(
                    color: widget.accent.withValues(alpha: 0.35),
                  ),
                );
              },
            )
          else
            ColoredBox(color: widget.accent.withValues(alpha: 0.35)),

          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.72),
                  ],
                ),
              ),
            ),
          ),

          if (count > 1) ...[
            Positioned(
              left: 8,
              top: 46,
              child: _InstituteNavButton(
                icon: Icons.chevron_left_rounded,
                enabled: _currentIndex > 0,
                onTap: () => _goTo(_currentIndex - 1),
              ),
            ),
            Positioned(
              right: 8,
              top: 46,
              child: _InstituteNavButton(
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
            bottom: 10,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.white.withValues(alpha: 0.92),
                  child: Icon(
                    widget.icon,
                    color: _primaryGreen,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.tagline,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _gold,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    widget.code,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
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

class _InstituteNavButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _InstituteNavButton({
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