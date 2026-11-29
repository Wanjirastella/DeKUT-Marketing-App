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
  int _currentHeroIndex = 0;

  static const List<_HeroSlide> _heroSlides = [
    _HeroSlide(
      title: 'Discover DeKUT.',
      subtitle:
          'A serene Nyeri campus built for innovation, hands-on learning, and vibrant student life.',
      imagePath: 'assets/images/campus_hero_1.jpg',
      accentColor: AppTheme.accentGold,
    ),
    _HeroSlide(
      title: 'Learn, Create & Belong.',
      subtitle:
          'From active student clubs and green spaces to practical discovery—experience DeKUT.',
      imagePath: 'assets/images/campus_hero_2.jpg',
      accentColor: AppTheme.emeraldAccent,
    ),
    _HeroSlide(
      title: 'Take Your Next Step.',
      subtitle:
          'Apply online, book a campus visit, or reach out with an inquiry anytime.',
      imagePath: 'assets/images/campus_hero_3.jpg',
      accentColor: AppTheme.accentGold,
    ),
  ];

  static const List<_WhyDekutCardData> _whyDekutCards = [
    _WhyDekutCardData(
      title: 'Diverse Student Clubs',
      eyebrow: 'STUDENT COMMUNITY',
      summary:
          'Join active groups where students build real skills, lead initiatives, and connect beyond lectures.',
      imagePath: 'assets/images/why_clubs.jpg',
      accentColor: AppTheme.primaryGreen,
      icon: Icons.groups_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Marketing Club',
          tag: 'Outreach & Media',
          shortDesc: 'Campaigns, storytelling, events & brand outreach.',
          fullDesc:
              'Students collaborate on campus promotions, event storytelling, creative media, and community outreach—building practical communication and teamwork skills.',
          imagePath: 'assets/images/club_marketing.jpg',
          accentColor: AppTheme.accentGold,
        ),
        _ClubSpotlight(
          name: 'Wildlife & Conservancy Club',
          tag: 'Nature & Conservation',
          shortDesc: 'Eco-walks, tree planting & protecting campus nature.',
          fullDesc:
              'Focused on environmental stewardship, biodiversity awareness, and appreciating DeKUT’s natural surroundings and conservation spaces.',
          imagePath: 'assets/images/club_wildlife.jpg',
          accentColor: AppTheme.emeraldAccent,
        ),
        _ClubSpotlight(
          name: 'Tech & Innovation Clubs',
          tag: 'Builders & Makers',
          shortDesc: 'Coding, prototyping, robotics & peer learning.',
          fullDesc:
              'A space for curious minds to experiment, build projects together, and learn from peers across disciplines.',
          imagePath: 'assets/images/club_tech.jpg',
          accentColor: AppTheme.academicBlue,
        ),
        _ClubSpotlight(
          name: 'Arts, Culture & Sports',
          tag: 'Active Campus',
          shortDesc: 'Music, drama, debate & recreation.',
          fullDesc:
              'Balances academic focus with creative expression, cultural showcase events, and active sports/recreation.',
          imagePath: 'assets/images/club_culture_sports.jpg',
          accentColor: AppTheme.crimsonAccent,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Green Eco-Campus in Nyeri',
      eyebrow: 'ENVIRONMENT',
      summary:
          'Study in a refreshing, nature-rich setting that encourages calm focus and outdoor balance.',
      imagePath: 'assets/images/why_eco_campus.jpg',
      accentColor: AppTheme.emeraldAccent,
      icon: Icons.park_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Scenic Grounds & Trails',
          tag: 'Fresh Air',
          shortDesc: 'Peaceful walkways and green open spaces.',
          fullDesc:
              'Wide green lawns and shaded paths give students a calm, refreshing atmosphere between classes and study sessions.',
          imagePath: 'assets/images/why_eco_campus.jpg',
          accentColor: AppTheme.emeraldAccent,
        ),
        _ClubSpotlight(
          name: 'Conservancy & Biodiversity',
          tag: 'Eco-Friendly',
          shortDesc: 'Rich flora and natural campus habitats.',
          fullDesc:
              'DeKUT’s commitment to its natural environment makes campus life feel distinct, grounded, and inspiring.',
          imagePath: 'assets/images/club_wildlife.jpg',
          accentColor: AppTheme.primaryGreen,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Hands-On & Practical Culture',
      eyebrow: 'LEARNING BY DOING',
      summary:
          'Strong emphasis on practical application, guided mentorship, and real-world problem solving.',
      imagePath: 'assets/images/why_practical.jpg',
      accentColor: AppTheme.accentGold,
      icon: Icons.construction_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Labs & Studio Spaces',
          tag: 'Practical Work',
          shortDesc: 'Dedicated spaces for experiments and projects.',
          fullDesc:
              'Students move beyond theory by testing ideas, working on projects, and gaining confidence through guided practice.',
          imagePath: 'assets/images/why_practical.jpg',
          accentColor: AppTheme.accentGold,
        ),
        _ClubSpotlight(
          name: 'Mentorship & Growth',
          tag: 'Supportive Guidance',
          shortDesc: 'Guidance that helps students grow step by step.',
          fullDesc:
              'Supportive mentors and peers help new students settle in, explore interests, and build strong habits.',
          imagePath: 'assets/images/club_marketing.jpg',
          accentColor: AppTheme.academicBlue,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Welcoming Student Life',
      eyebrow: 'CAMPUS SPIRIT',
      summary:
          'A friendly, inclusive atmosphere where friendships form easily and every student can thrive.',
      imagePath: 'assets/images/why_student_life.jpg',
      accentColor: AppTheme.academicBlue,
      icon: Icons.favorite_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Peer Connections',
          tag: 'Community',
          shortDesc: 'Collaborative study and social spaces.',
          fullDesc:
              'Students from diverse backgrounds connect over shared projects, clubs, and everyday campus moments.',
          imagePath: 'assets/images/why_student_life.jpg',
          accentColor: AppTheme.academicBlue,
        ),
        _ClubSpotlight(
          name: 'Balanced Campus Rhythm',
          tag: 'Wellbeing',
          shortDesc: 'Room for focus, rest, and personal growth.',
          fullDesc:
              'A structured yet welcoming campus rhythm supports both academic dedication and personal wellbeing.',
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
          'The main entry point welcoming students, families, and guests to Dedan Kimathi University.',
      imagePath: 'assets/images/tour_gate.jpg',
      accent: AppTheme.primaryGreen,
    ),
    _CampusSpot(
      name: 'Resource Centre & Library',
      tag: 'Study Hub',
      description:
          'Bright, quiet study spaces and learning resources supporting individual and group work.',
      imagePath: 'assets/images/tour_library.jpg',
      accent: AppTheme.academicBlue,
    ),
    _CampusSpot(
      name: 'Conservancy & Green Grounds',
      tag: 'Nature',
      description:
          'Lush greenery and natural trails that define DeKUT’s eco-conscious campus feel.',
      imagePath: 'assets/images/tour_conservancy.jpg',
      accent: AppTheme.emeraldAccent,
    ),
    _CampusSpot(
      name: 'Student Spaces & Grounds',
      tag: 'Campus Life',
      description:
          'Gathering spots for club activities, conversations, and student events.',
      imagePath: 'assets/images/tour_student_spaces.jpg',
      accent: AppTheme.accentGold,
    ),
  ];

  @override
  void dispose() {
    _heroController.dispose();
    super.dispose();
  }

  // TODO: Replace with your existing Apply Online url_launcher implementation
  Future<void> _onApplyOnline() async {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Opening DeKUT Online Application...')),
      );
  }

  // TODO: Replace with your existing "Plan a campus visit" modal/dialog
  void _onBookVisit() {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Opening Plan a Campus Visit...')),
      );
  }

  // TODO: Replace with your existing Inquiry modal/dialog if you already have one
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
              child: const Text('Submit Inquiry'),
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
                    label: const Text('Ask About This'),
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
                label: const Text('Book a Visit to See It'),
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
            _buildHeroCarousel(),
            const SizedBox(height: 30),

            // Section 1: Why DeKUT? (Photo cards + descriptions + clubs)
            _SectionWrapper(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeading(
                    eyebrow: 'WHY DEKUT',
                    title: 'What Makes DeKUT Special',
                    subtitle:
                        'Photos, stories, and student clubs—tap any highlight or club to read more.',
                    headingColor: headingColor,
                    mutedColor: mutedColor,
                  ),
                  const SizedBox(height: 18),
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
                          mainAxisExtent: 355,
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
            const SizedBox(height: 32),

            // Section 2: Campus Tour Photo Strip
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SectionHeading(
                    eyebrow: 'CAMPUS TOUR',
                    title: 'Around the Grounds',
                    subtitle:
                        'Browse campus spots and tap any photo for a closer view.',
                    headingColor: headingColor,
                    mutedColor: mutedColor,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 215,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: _tourSpots.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final spot = _tourSpots[index];
                      return InkWell(
                        onTap: () => _openTourSpotSheet(spot),
                        borderRadius: BorderRadius.circular(18),
                        child: SizedBox(
                          width: 255,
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
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment: CrossAxisAlignment.start,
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
              ],
            ),
            const SizedBox(height: 32),

            // Section 3: Apply Online, Book a Visit & Inquiry
            _SectionWrapper(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.darkSurface : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Connect With DeKUT',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: headingColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Ready to apply, visit the campus in person, or ask a question?',
                      style: TextStyle(fontSize: 13.5, color: mutedColor),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton.icon(
                          onPressed: _onApplyOnline,
                          icon: const Icon(Icons.assignment_turned_in_outlined,
                              size: 18),
                          label: const Text('Apply Online'),
                          style: FilledButton.styleFrom(
                            backgroundColor: isDark
                                ? AppTheme.emeraldAccent
                                : AppTheme.primaryGreen,
                            foregroundColor: isDark
                                ? AppTheme.darkBackground
                                : Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: _onBookVisit,
                          icon: const Icon(Icons.calendar_month_outlined,
                              size: 18),
                          label: const Text('Book a Visit'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: isDark
                                ? AppTheme.accentGold
                                : AppTheme.deepForestGreen,
                            side: BorderSide(
                              color: isDark
                                  ? AppTheme.accentGold
                                  : AppTheme.primaryGreen,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => _onInquiry(),
                          icon: Icon(
                            Icons.mail_outline_rounded,
                            size: 18,
                            color: isDark
                                ? AppTheme.accentGold
                                : AppTheme.academicBlue,
                          ),
                          label: Text(
                            'Inquiry',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppTheme.accentGold
                                  : AppTheme.academicBlue,
                            ),
                          ),
                        ),
                      ],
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

  Widget _buildHeroCarousel() {
    return SizedBox(
      height: 330,
      width: double.infinity,
      child: Stack(
        children: [
          PageView.builder(
            controller: _heroController,
            itemCount: _heroSlides.length,
            onPageChanged: (index) => setState(() => _currentHeroIndex = index),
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
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppTheme.deepForestGreen.withValues(alpha: 0.45),
                          Colors.black.withValues(alpha: 0.78),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 46),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 720),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              slide.title,
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              slide.subtitle,
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.white70,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 12,
                              runSpacing: 10,
                              children: [
                                ElevatedButton(
                                  onPressed: _onApplyOnline,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.accentGold,
                                    foregroundColor: AppTheme.deepForestGreen,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Apply Online',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w700),
                                  ),
                                ),
                                OutlinedButton(
                                  onPressed: _onBookVisit,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    side:
                                        const BorderSide(color: Colors.white70),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Plan a Visit',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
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
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? AppTheme.accentGold : Colors.white54,
                    borderRadius: BorderRadius.circular(999),
                  ),
                );
              }),
            ),
          ),
        ],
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
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: SizedBox(
              height: 122,
              width: double.infinity,
              child: _PhotoSlot(
                imagePath: data.imagePath,
                accentColor: data.accentColor,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Column(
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
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: headingColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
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
                  const Spacer(),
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
                accentColor.withValues(alpha: 0.6),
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
                color: Colors.white,
                size: 26,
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
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final String imagePath;
  final Color accentColor;
}

class _WhyDekutCardData {
  const _WhyDekutCardData({
    required this.title,
    required this.eyebrow,
    required this.summary,
    required this.imagePath,
    required this.accentColor,
    required this.icon,
    required this.subItems,
  });

  final String title;
  final String eyebrow;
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
    required this.shortDesc,
    required this.fullDesc,
    required this.imagePath,
    required this.accentColor,
  });

  final String name;
  final String tag;
  final String shortDesc;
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