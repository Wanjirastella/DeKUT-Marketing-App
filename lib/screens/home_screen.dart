import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onNavigate});

  final ValueChanged<int>? onNavigate;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _heroController = PageController();
  final ScrollController _tourScrollController = ScrollController();

  Timer? _heroTimer;
  Timer? _tourTimer;
  DateTime? _pauseAutoScrollUntil;

  int _currentHeroIndex = 0;

  static const List<_HeroSlide> _heroSlides = [
    _HeroSlide(
      eyebrow: 'DEDAN KIMATHI UNIVERSITY OF TECHNOLOGY',
      title: 'A Campus Built for Growth.',
      subtitle:
          'A calm Nyeri setting where hands-on learning, active clubs, and campus life come together.',
      imagePath: 'assets/images/campus_hero_1.jpg',
      accentColor: AppTheme.accentGold,
    ),
    _HeroSlide(
      eyebrow: 'STUDENT LIFE & COMMUNITY',
      title: 'Where Ideas & People Meet.',
      subtitle:
          'From student-led clubs and conservation trails to collaborative spaces—experience DeKUT.',
      imagePath: 'assets/images/campus_hero_2.jpg',
      accentColor: AppTheme.emeraldAccent,
    ),
    _HeroSlide(
      eyebrow: 'NYERI ECO-CAMPUS',
      title: 'Nature Meets Innovation.',
      subtitle:
          'Green open spaces, focused study environments, and a welcoming student community.',
      imagePath: 'assets/images/campus_hero_3.jpg',
      accentColor: AppTheme.accentGold,
    ),
  ];

  static const List<_WhyDekutCardData> _whyDekutCards = [
    _WhyDekutCardData(
      title: 'Diverse Student Clubs',
      summary:
          'Join active clubs to build communication, leadership, and teamwork skills beyond class.',
      imagePath: 'assets/images/why_clubs.jpg',
      accentColor: AppTheme.primaryGreen,
      icon: Icons.groups_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Marketing Club',
          tag: 'Brand & Outreach',
          fullDesc:
              'The Marketing Club brings students together around event promotion, campus storytelling, visual outreach, and audience engagement—ideal for students who enjoy people, creativity, and communication.',
          imagePath: 'assets/images/club_marketing.jpg',
          accentColor: AppTheme.accentGold,
        ),
        _ClubSpotlight(
          name: 'Wildlife & Conservancy Club',
          tag: 'Nature & Conservation',
          fullDesc:
              'Members engage in environmental awareness, tree planting, nature walks, and caring for DeKUT’s green conservation spaces and local biodiversity.',
          imagePath: 'assets/images/club_wildlife.jpg',
          accentColor: AppTheme.emeraldAccent,
        ),
        _ClubSpotlight(
          name: 'Tech & Innovation',
          tag: 'Projects & Learning',
          fullDesc:
              'A collaborative circle where students share coding, hardware, and problem-solving ideas through workshops and peer projects.',
          imagePath: 'assets/images/club_tech.jpg',
          accentColor: AppTheme.academicBlue,
        ),
        _ClubSpotlight(
          name: 'Culture, Arts & Sports',
          tag: 'Campus Energy',
          fullDesc:
              'From music, drama, and debate to outdoor games and fitness, students stay active and express their creativity all year.',
          imagePath: 'assets/images/club_culture_sports.jpg',
          accentColor: AppTheme.crimsonAccent,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Green Eco-Campus in Nyeri',
      summary:
          'Fresh air, tree-lined walkways, and a tranquil environment that keeps studying refreshing.',
      imagePath: 'assets/images/why_eco_campus.jpg',
      accentColor: AppTheme.emeraldAccent,
      icon: Icons.park_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Conservancy & Trails',
          tag: 'Eco-Campus',
          fullDesc:
              'DeKUT’s green surroundings and natural trails give students a calm, restorative space to walk, reflect, and connect with nature.',
          imagePath: 'assets/images/club_wildlife.jpg',
          accentColor: AppTheme.emeraldAccent,
        ),
        _ClubSpotlight(
          name: 'Nyeri Highland Setting',
          tag: 'Calm Atmosphere',
          fullDesc:
              'Situated in Nyeri, the campus offers a focused, less-rushed environment well suited for concentrated learning.',
          imagePath: 'assets/images/why_eco_campus.jpg',
          accentColor: AppTheme.primaryGreen,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Practical & Hands-On Focus',
      summary:
          'Learn through applied work, structured guidance, and real projects—not theory alone.',
      imagePath: 'assets/images/why_practical.jpg',
      accentColor: AppTheme.accentGold,
      icon: Icons.build_circle_outlined,
      subItems: [
        _ClubSpotlight(
          name: 'Applied Learning',
          tag: 'Real Practice',
          fullDesc:
              'Courses and campus activities emphasize turning concepts into practical output, teamwork, and everyday problem solving.',
          imagePath: 'assets/images/why_practical.jpg',
          accentColor: AppTheme.accentGold,
        ),
        _ClubSpotlight(
          name: 'Mentorship & Guidance',
          tag: 'Skill Building',
          fullDesc:
              'Accessible guidance helps students navigate academic expectations, club leadership, and personal growth.',
          imagePath: 'assets/images/club_marketing.jpg',
          accentColor: AppTheme.academicBlue,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Supportive Campus Community',
      summary:
          'A welcoming student culture where newcomers settle in quickly and build lasting friendships.',
      imagePath: 'assets/images/why_student_life.jpg',
      accentColor: AppTheme.academicBlue,
      icon: Icons.favorite_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Peer Support',
          tag: 'Belonging',
          fullDesc:
              'Shared study sessions, club meetups, and campus events make it easy to build friendships and feel at home.',
          imagePath: 'assets/images/why_student_life.jpg',
          accentColor: AppTheme.academicBlue,
        ),
        _ClubSpotlight(
          name: 'Balanced Student Life',
          tag: 'Wellbeing',
          fullDesc:
              'A healthy balance between academics, clubs, recreation, and rest helps students stay motivated.',
          imagePath: 'assets/images/club_culture_sports.jpg',
          accentColor: AppTheme.crimsonAccent,
        ),
      ],
    ),
  ];

  static const List<_CampusSpot> _tourSpots = [
    _CampusSpot(
      name: 'Main Gate & Entrance',
      tag: 'Welcome',
      description:
          'The main entry point welcoming prospective students, families, and visitors to DeKUT.',
      imagePath: 'assets/images/tour_gate.jpg',
      accent: AppTheme.primaryGreen,
    ),
    _CampusSpot(
      name: 'Resource Centre & Library',
      tag: 'Study Hub',
      description:
          'Quiet reading areas and learning resources for focused study and group collaboration.',
      imagePath: 'assets/images/tour_library.jpg',
      accent: AppTheme.academicBlue,
    ),
    _CampusSpot(
      name: 'Conservancy & Green Grounds',
      tag: 'Nature',
      description:
          'Lush greenery and natural trails that give DeKUT its signature eco-campus feel.',
      imagePath: 'assets/images/tour_conservancy.jpg',
      accent: AppTheme.emeraldAccent,
    ),
    _CampusSpot(
      name: 'Student Spaces & Grounds',
      tag: 'Student Life',
      description:
          'Open areas and gathering spots where clubs meet, connect, and host activities.',
      imagePath: 'assets/images/tour_student_spaces.jpg',
      accent: AppTheme.accentGold,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScrollTimers();
  }

  void _pauseAutoScrollBriefly() {
    _pauseAutoScrollUntil = DateTime.now().add(const Duration(seconds: 6));
  }

  bool get _isAutoScrollPaused {
    final until = _pauseAutoScrollUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  void _startAutoScrollTimers() {
    _heroTimer = Timer.periodic(const Duration(milliseconds: 4500), (_) {
      if (!mounted || _isAutoScrollPaused || !_heroController.hasClients) return;
      final nextIndex = (_currentHeroIndex + 1) % _heroSlides.length;
      _heroController.animateToPage(
        nextIndex,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOutCubic,
      );
    });

    _tourTimer = Timer.periodic(const Duration(milliseconds: 35), (_) {
      if (!mounted || _isAutoScrollPaused || !_tourScrollController.hasClients) {
        return;
      }
      final maxExtent = _tourScrollController.position.maxScrollExtent;
      if (maxExtent <= 0) return;

      final nextOffset = _tourScrollController.offset + 0.7;
      if (nextOffset >= maxExtent) {
        _tourScrollController.jumpTo(0);
      } else {
        _tourScrollController.jumpTo(nextOffset);
      }
    });
  }

  @override
  void dispose() {
    _heroTimer?.cancel();
    _tourTimer?.cancel();
    _heroController.dispose();
    _tourScrollController.dispose();
    super.dispose();
  }

  // TODO: Hook this to your existing Apply Online url_launcher method
  Future<void> _onApplyOnline() async {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Opening DeKUT Online Application...')),
      );
  }

  // TODO: Hook this to your existing Plan a Visit modal/dialog
  void _onBookVisit() {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Opening Plan a Campus Visit...')),
      );
  }

  // TODO: Hook this to your existing Inquiry modal/dialog if you already have one
  void _onInquiry({String? prefilledTopic}) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final messageController = TextEditingController(
      text: prefilledTopic != null ? 'Inquiry about $prefilledTopic: ' : '',
    );

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Send an Inquiry'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(labelText: 'Your Name'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(labelText: 'Email Address'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: messageController,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Your Inquiry'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                if (!mounted) return;
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      content: Text('Your inquiry has been submitted.'),
                    ),
                  );
              },
              child: const Text('Send Inquiry'),
            ),
          ],
        );
      },
    ).whenComplete(() {
      nameController.dispose();
      emailController.dispose();
      messageController.dispose();
    });
  }

  void _openSpotlightSheet(_ClubSpotlight item) {
    _pauseAutoScrollBriefly();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 185,
                  width: double.infinity,
                  child: _PhotoSlot(
                    imagePath: item.imagePath,
                    accentColor: item.accentColor,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: item.accentColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  item.tag,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: item.accentColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.name,
                style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                item.fullDesc,
                style: const TextStyle(fontSize: 14.5, height: 1.55),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _onBookVisit();
                    },
                    icon: const Icon(Icons.calendar_today_outlined, size: 17),
                    label: const Text('Book a Visit'),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _onInquiry(prefilledTopic: item.name);
                    },
                    icon: const Icon(Icons.help_outline_rounded, size: 18),
                    label: const Text('Send Inquiry'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _openTourSpotSheet(_CampusSpot spot) {
    _pauseAutoScrollBriefly();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: _PhotoSlot(
                    imagePath: spot.imagePath,
                    accentColor: spot.accent,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: spot.accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  spot.tag,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: spot.accent,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                spot.name,
                style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                spot.description,
                style: const TextStyle(fontSize: 14.5, height: 1.5),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  _onBookVisit();
                },
                icon: const Icon(Icons.calendar_month_outlined, size: 18),
                label: const Text('Book a Visit'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headingColor = isDark ? Colors.white : AppTheme.deepForestGreen;
    final mutedColor = isDark ? Colors.white70 : Colors.grey.shade700;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAutoHeroCarousel(),
            const SizedBox(height: 28),

            // Why DeKUT (Photo cards + club spotlights)
            _SectionWrapper(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeading(
                    eyebrow: 'WHY DEKUT',
                    title: 'What Makes DeKUT Special',
                    subtitle:
                        'Tap any club or highlight badge to view its photo and details.',
                    headingColor: headingColor,
                    mutedColor: mutedColor,
                  ),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isTwoCol = constraints.maxWidth >= 680;
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _whyDekutCards.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isTwoCol ? 2 : 1,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: 286,
                        ),
                        itemBuilder: (context, index) {
                          return _WhyDekutCard(
                            data: _whyDekutCards[index],
                            isDark: isDark,
                            headingColor: headingColor,
                            mutedColor: mutedColor,
                            onSelectSpotlight: _openSpotlightSheet,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Aligned Auto-Scrolling Campus Tour Strip
            _SectionWrapper(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeading(
                    eyebrow: 'CAMPUS TOUR',
                    title: 'Around the Grounds',
                    subtitle:
                        'Auto-scrolling campus tour—swipe or tap any spot to inspect.',
                    headingColor: headingColor,
                    mutedColor: mutedColor,
                  ),
                  const SizedBox(height: 14),
                  NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification is ScrollStartNotification &&
                          notification.dragDetails != null) {
                        _pauseAutoScrollBriefly();
                      }
                      return false;
                    },
                    child: SizedBox(
                      height: 215,
                      child: ListView.separated(
                        controller: _tourScrollController,
                        scrollDirection: Axis.horizontal,
                        itemCount: _tourSpots.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 14),
                        itemBuilder: (context, index) {
                          final spot = _tourSpots[index];
                          return InkWell(
                            onTap: () => _openTourSpotSheet(spot),
                            borderRadius: BorderRadius.circular(18),
                            child: SizedBox(
                              width: 260,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    _PhotoSlot(
                                      imagePath: spot.imagePath,
                                      accentColor: spot.accent,
                                    ),
                                    DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withValues(alpha: 0.80),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: spot.accent,
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              spot.tag,
                                              style: const TextStyle(
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.black87,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            spot.name,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Action Hub: Apply Online, Book a Visit & Inquiry
            _SectionWrapper(
              child: _ConnectHubCard(
                isDark: isDark,
                headingColor: headingColor,
                mutedColor: mutedColor,
                onApplyOnline: _onApplyOnline,
                onBookVisit: _onBookVisit,
                onInquiry: () => _onInquiry(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAutoHeroCarousel() {
    return SizedBox(
      height: 290,
      width: double.infinity,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollStartNotification &&
              notification.dragDetails != null) {
            _pauseAutoScrollBriefly();
          }
          return false;
        },
        child: Stack(
          children: [
            PageView.builder(
              controller: _heroController,
              itemCount: _heroSlides.length,
              onPageChanged: (index) =>
                  setState(() => _currentHeroIndex = index),
              itemBuilder: (context, index) {
                final slide = _heroSlides[index];
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    _PhotoSlot(
                      imagePath: slide.imagePath,
                      accentColor: slide.accentColor,
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.deepForestGreen.withValues(alpha: 0.72),
                            Colors.black.withValues(alpha: 0.78),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 42),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 740),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                slide.eyebrow,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.4,
                                  color: AppTheme.accentGold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                slide.title,
                                style: const TextStyle(
                                  fontSize: 31,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  height: 1.15,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                slide.subtitle,
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  color: Colors.white70,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            Positioned(
              bottom: 14,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_heroSlides.length, (index) {
                  final active = index == _currentHeroIndex;
                  return GestureDetector(
                    onTap: () {
                      _pauseAutoScrollBriefly();
                      _heroController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOut,
                      );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: active ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active ? AppTheme.accentGold : Colors.white54,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WhyDekutCard extends StatelessWidget {
  const _WhyDekutCard({
    required this.data,
    required this.isDark,
    required this.headingColor,
    required this.mutedColor,
    required this.onSelectSpotlight,
  });

  final _WhyDekutCardData data;
  final bool isDark;
  final Color headingColor;
  final Color mutedColor;
  final ValueChanged<_ClubSpotlight> onSelectSpotlight;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppTheme.deepForestGreen.withValues(alpha: 0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: SizedBox(
              height: 112,
              width: double.infinity,
              child: _PhotoSlot(
                imagePath: data.imagePath,
                accentColor: data.accentColor,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, 11, 15, 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(data.icon, size: 18, color: data.accentColor),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              data.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                                color: headingColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        data.summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.35,
                          color: mutedColor,
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: data.subItems.map((sub) {
                      return InkWell(
                        onTap: () => onSelectSpotlight(sub),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: sub.accentColor
                                .withValues(alpha: isDark ? 0.18 : 0.11),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: sub.accentColor.withValues(alpha: 0.45),
                            ),
                          ),
                          child: Text(
                            sub.name,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? Colors.white
                                  : AppTheme.deepForestGreen,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectHubCard extends StatelessWidget {
  const _ConnectHubCard({
    required this.isDark,
    required this.headingColor,
    required this.mutedColor,
    required this.onApplyOnline,
    required this.onBookVisit,
    required this.onInquiry,
  });

  final bool isDark;
  final Color headingColor;
  final Color mutedColor;
  final VoidCallback onApplyOnline;
  final VoidCallback onBookVisit;
  final VoidCallback onInquiry;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [AppTheme.darkSurface, AppTheme.darkElevated]
              : const [Colors.white, Color(0xFFF1F7F3)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark
              ? AppTheme.accentGold.withValues(alpha: 0.45)
              : AppTheme.primaryGreen.withValues(alpha: 0.25),
          width: 1.2,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppTheme.deepForestGreen.withValues(alpha: 0.08),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: const Row(
              children: [
                Expanded(
                  child: ColoredBox(
                    color: AppTheme.primaryGreen,
                    child: SizedBox(height: 4),
                  ),
                ),
                Expanded(
                  child: ColoredBox(
                    color: AppTheme.accentGold,
                    child: SizedBox(height: 4),
                  ),
                ),
                Expanded(
                  child: ColoredBox(
                    color: AppTheme.academicBlue,
                    child: SizedBox(height: 4),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NEXT STEPS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    color: AppTheme.accentGold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Connect With DeKUT',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Start your online application, schedule a campus visit, or ask a question directly.',
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: mutedColor,
                  ),
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isRow = constraints.maxWidth >= 620;
                    final tiles = [
                      _ActionTile(
                        title: 'Apply Online',
                        subtitle: 'Begin your application',
                        icon: Icons.edit_note_rounded,
                        filled: true,
                        accentColor: isDark
                            ? AppTheme.emeraldAccent
                            : AppTheme.primaryGreen,
                        foregroundColor: isDark
                            ? AppTheme.darkBackground
                            : Colors.white,
                        onTap: onApplyOnline,
                      ),
                      _ActionTile(
                        title: 'Book a Visit',
                        subtitle: 'Plan a campus tour',
                        icon: Icons.calendar_month_rounded,
                        filled: false,
                        accentColor: isDark
                            ? AppTheme.accentGold
                            : AppTheme.primaryGreen,
                        foregroundColor: headingColor,
                        onTap: onBookVisit,
                      ),
                      _ActionTile(
                        title: 'Send Inquiry',
                        subtitle: 'Ask our team a question',
                        icon: Icons.mark_email_read_outlined,
                        filled: false,
                        accentColor: isDark
                            ? AppTheme.accentGold
                            : AppTheme.academicBlue,
                        foregroundColor: headingColor,
                        onTap: onInquiry,
                      ),
                    ];

                    if (isRow) {
                      return Row(
                        children: [
                          Expanded(child: tiles[0]),
                          const SizedBox(width: 12),
                          Expanded(child: tiles[1]),
                          const SizedBox(width: 12),
                          Expanded(child: tiles[2]),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        tiles[0],
                        const SizedBox(height: 10),
                        tiles[1],
                        const SizedBox(height: 10),
                        tiles[2],
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.filled,
    required this.accentColor,
    required this.foregroundColor,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool filled;
  final Color accentColor;
  final Color foregroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: filled ? accentColor : accentColor.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: filled
                  ? AppTheme.accentGold
                  : accentColor.withValues(alpha: 0.55),
              width: filled ? 1.2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 22,
                color: filled ? foregroundColor : accentColor,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: foregroundColor,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: foregroundColor.withValues(alpha: 0.78),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhotoSlot extends StatelessWidget {
  const _PhotoSlot({
    required this.imagePath,
    required this.accentColor,
  });

  final String imagePath;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.deepForestGreen,
                accentColor.withValues(alpha: 0.65),
              ],
            ),
          ),
          alignment: Alignment.center,
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.add_photo_alternate_outlined,
                
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                imagePath,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionWrapper extends StatelessWidget {
  const _SectionWrapper({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: child,
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.headingColor,
    required this.mutedColor,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final Color headingColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
            color: AppTheme.accentGold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: headingColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(fontSize: 13.5, color: mutedColor),
        ),
      ],
    );
  }
}

class _HeroSlide {
  const _HeroSlide({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.accentColor,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String imagePath;
  final Color accentColor;
}

class _WhyDekutCardData {
  const _WhyDekutCardData({
    required this.title,
    required this.summary,
    required this.imagePath,
    required this.accentColor,
    required this.icon,
    required this.subItems,
  });

  final String title;
  final String summary;
  final String imagePath;
  final Color accentColor;
  final IconData icon;
  final List<_ClubSpotlight> subItems;
}

class _ClubSpotlight {
  const _ClubSpotlight({
    required this.name,
    required this.tag,
    required this.fullDesc,
    required this.imagePath,
    required this.accentColor,
  });

  final String name;
  final String tag;
  final String fullDesc;
  final String imagePath;
  final Color accentColor;
}

class _CampusSpot {
  const _CampusSpot({
    required this.name,
    required this.tag,
    required this.description,
    required this.imagePath,
    required this.accent,
  });

  final String name;
  final String tag;
  final String description;
  final String imagePath;
  final Color accent;
}