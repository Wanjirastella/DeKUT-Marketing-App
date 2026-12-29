import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/submission_service.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onNavigate});

  final ValueChanged<int>? onNavigate;

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  void openInquiryDialog({String? prefilledTopic}) =>
      _onInquiry(prefilledTopic: prefilledTopic);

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
      detailDescription:
          'Student life at DeKUT thrives through active clubs and societies where learners build confidence, organize events, lead peers, and explore interests outside the lecture hall.',
      imagePath: 'assets/images/why_clubs.jpg',
      imageAlignment: Alignment(0, -0.25),
      accentColor: AppTheme.primaryGreen,
      icon: Icons.groups_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Marketing Club',
          tag: 'Brand & Outreach',
          fullDesc:
              'The Marketing Club brings students together around event promotion, campus storytelling, visual outreach, and audience engagement—ideal for students who enjoy people, creativity, and communication.',
          imagePath: 'assets/images/club_marketing.jpg',
          imageAlignment: Alignment(0, -0.25),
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
          imageAlignment: Alignment(0, -0.25),
          accentColor: AppTheme.academicBlue,
        ),
        _ClubSpotlight(
          name: 'Culture, Arts & Sports',
          tag: 'Campus Energy',
          fullDesc:
              'From music, drama, and debate to outdoor games and fitness, students stay active and express their creativity all year.',
          imagePath: 'assets/images/club_culture_sports.jpg',
          imageAlignment: Alignment(0, -0.25),
          accentColor: AppTheme.crimsonAccent,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Green Eco-Campus in Nyeri',
      summary:
          'Fresh air, tree-lined walkways, and a tranquil environment that keeps studying refreshing.',
      detailDescription:
          'Set against the scenic Nyeri highlands, DeKUT combines natural greenery, quiet study spots, and conservation grounds that create a peaceful backdrop for academic focus.',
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
      detailDescription:
          'Programmes at DeKUT emphasize practical skills, laboratory and studio work, mentorship, and real-world problem solving so graduates are ready for industry and enterprise.',
      imagePath: 'assets/images/why_practical.jpg',
      imageAlignment: Alignment(0, -0.2),
      accentColor: AppTheme.accentGold,
      icon: Icons.build_circle_outlined,
      subItems: [
        _ClubSpotlight(
          name: 'Applied Learning',
          tag: 'Real Practice',
          fullDesc:
              'Courses and campus activities emphasize turning concepts into practical output, teamwork, and everyday problem solving.',
          imagePath: 'assets/images/why_practical.jpg',
          imageAlignment: Alignment(0, -0.2),
          accentColor: AppTheme.accentGold,
        ),
        _ClubSpotlight(
          name: 'Mentorship & Guidance',
          tag: 'Skill Building',
          fullDesc:
              'Accessible guidance helps students navigate academic expectations, club leadership, and personal growth.',
          imagePath: 'assets/images/club_marketing.jpg',
          imageAlignment: Alignment(0, -0.25),
          accentColor: AppTheme.academicBlue,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Supportive Campus Community',
      summary:
          'A welcoming student culture where newcomers settle in quickly and build lasting friendships.',
      detailDescription:
          'From orientation to peer study groups and cultural celebrations, students find an encouraging community that supports personal growth and academic consistency.',
      imagePath: 'assets/images/why_student_life.jpg',
      imageAlignment: Alignment(0, -0.2),
      accentColor: AppTheme.academicBlue,
      icon: Icons.favorite_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Peer Support',
          tag: 'Belonging',
          fullDesc:
              'Shared study sessions, club meetups, and campus events make it easy to build friendships and feel at home.',
          imagePath: 'assets/images/why_student_life.jpg',
          imageAlignment: Alignment(0, -0.2),
          accentColor: AppTheme.academicBlue,
        ),
        _ClubSpotlight(
          name: 'Balanced Student Life',
          tag: 'Wellbeing',
          fullDesc:
              'A healthy balance between academics, clubs, recreation, and rest helps students stay motivated.',
          imagePath: 'assets/images/club_culture_sports.jpg',
          imageAlignment: Alignment(0, -0.25),
          accentColor: AppTheme.crimsonAccent,
        ),
      ],
    ),
    _WhyDekutCardData(
      title: 'Graduation Guaranteed',
      summary:
          'Structured academics, clear progression, and focused support from admission to graduation.',
      detailDescription:
          'With clear curriculum structure, academic advising, and hands-on milestones, students stay on a steady path to complete their programme and graduate on schedule.',
      imagePath: 'assets/images/grad1.jpg',
      imageAlignment: Alignment(0, -0.25),
      accentColor: AppTheme.accentGold,
      icon: Icons.workspace_premium_rounded,
      subItems: [
        _ClubSpotlight(
          name: 'Graduation Ceremony',
          tag: 'Academic Milestone',
          fullDesc:
              'Celebrating students who complete their studies and step forward with practical skills, confidence, and DeKUT credentials.',
          imagePath: 'assets/images/grad2.jpg',
          imageAlignment: Alignment(0, -0.25),
          accentColor: AppTheme.accentGold,
        ),
        _ClubSpotlight(
          name: 'Graduands & Robes',
          tag: 'Steady Track',
          fullDesc:
              'Structured semesters, workshops, and mentorship help keep learners moving forward toward graduation.',
          imagePath: 'assets/images/grad3.jpg',
          imageAlignment: Alignment(0, -0.2),
          accentColor: AppTheme.primaryGreen,
        ),
        _ClubSpotlight(
          name: 'Celebration Moments',
          tag: 'Campus Pride',
          fullDesc:
              'Graduation brings together families, peers, and faculty to celebrate years of hard work and growth.',
          imagePath: 'assets/images/grad4.jpg',
          imageAlignment: Alignment(0, -0.2),
          accentColor: AppTheme.academicBlue,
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

  Future<void> _onApplyOnline() async {
    final uri = Uri.parse('https://admissions.dkut.ac.ke/');
    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!launched && mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Could not open admissions.dkut.ac.ke'),
          ),
        );
    }
  }

  void _onBookVisit() {
    final institutionController = TextEditingController();
    final countController = TextEditingController(text: '1');
    final reasonController = TextEditingController();
    DateTime selectedDate = DateTime.now().add(const Duration(days: 3));
    bool isSubmitting = false;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final formattedDate =
                '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';

            return AlertDialog(
              title: const Text('Book a Campus Visit'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: institutionController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'School / Institution or Visitor Name',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: countController,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Number of Visitors / Students',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: Text('Visit Date: $formattedDate')),
                        TextButton(
                          onPressed: isSubmitting
                              ? null
                              : () async {
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: selectedDate,
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime.now()
                                        .add(const Duration(days: 180)),
                                  );
                                  if (picked != null) {
                                    setDialogState(() => selectedDate = picked);
                                  }
                                },
                          child: const Text('Pick Date'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: reasonController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Reason / Areas of Interest',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: isSubmitting
                      ? null
                      : () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          final institution = institutionController.text.trim();
                          final count =
                              int.tryParse(countController.text.trim()) ?? 1;
                          final reason = reasonController.text.trim();

                          if (institution.isEmpty || reason.isEmpty) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please enter your name/institution and reason for visiting.',
                                  ),
                                ),
                              );
                            return;
                          }

                          setDialogState(() => isSubmitting = true);
                          try {
                            await SubmissionService.submitCampusVisit(
                              institutionName: institution,
                              studentCount: count < 1 ? 1 : count,
                              visitDate: selectedDate,
                              reason: reason,
                            );
                            if (dialogContext.mounted) {
                              Navigator.of(dialogContext).pop();
                            }
                            if (!mounted) return;
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Campus visit request submitted.',
                                  ),
                                ),
                              );
                          } catch (e) {
                            setDialogState(() => isSubmitting = false);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    e.toString().replaceFirst('Exception: ', ''),
                                  ),
                                ),
                              );
                          }
                        },
                  child: Text(isSubmitting ? 'Submitting...' : 'Confirm Visit'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _onInquiry({String? prefilledTopic}) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();
    final subjectController = TextEditingController(
      text: prefilledTopic != null ? 'Inquiry about $prefilledTopic' : '',
    );
    final messageController = TextEditingController();
    String category = 'Admissions & Courses';
    bool isSubmitting = false;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Send an Inquiry'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(labelText: 'Full Name'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration:
                          const InputDecoration(labelText: 'Email Address'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      decoration:
                          const InputDecoration(labelText: 'Phone Number'),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: category,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: const [
                        DropdownMenuItem(
                          value: 'Admissions & Courses',
                          child: Text('Admissions & Courses'),
                        ),
                        DropdownMenuItem(
                          value: 'Campus Life & Clubs',
                          child: Text('Campus Life & Clubs'),
                        ),
                        DropdownMenuItem(
                          value: 'Campus Visits',
                          child: Text('Campus Visits'),
                        ),
                        DropdownMenuItem(
                          value: 'General Enquiry',
                          child: Text('General Enquiry'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() => category = value);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: subjectController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(labelText: 'Subject'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: messageController,
                      maxLines: 3,
                      decoration: const InputDecoration(labelText: 'Message'),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: isSubmitting
                      ? null
                      : () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          final fullName = nameController.text.trim();
                          final email = emailController.text.trim();
                          final phone = phoneController.text.trim();
                          final subject = subjectController.text.trim();
                          final message = messageController.text.trim();

                          if (fullName.isEmpty ||
                              email.isEmpty ||
                              subject.isEmpty ||
                              message.isEmpty) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please fill in your name, email, subject, and message.',
                                  ),
                                ),
                              );
                            return;
                          }

                          setDialogState(() => isSubmitting = true);
                          try {
                            await SubmissionService.submitEnquiry(
                              fullName: fullName,
                              email: email,
                              phone: phone,
                              category: category,
                              subject: subject,
                              message: message,
                            );
                            if (dialogContext.mounted) {
                              Navigator.of(dialogContext).pop();
                            }
                            if (!mounted) return;
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Your inquiry has been submitted.',
                                  ),
                                ),
                              );
                          } catch (e) {
                            setDialogState(() => isSubmitting = false);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    e.toString().replaceFirst('Exception: ', ''),
                                  ),
                                ),
                              );
                          }
                        },
                  child: Text(isSubmitting ? 'Sending...' : 'Send Inquiry'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _openWhyDekutCardSheet(_WhyDekutCardData data) {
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
                  height: 195,
                  width: double.infinity,
                  child: _PhotoSlot(
                    imagePath: data.imagePath,
                    accentColor: data.accentColor,
                    alignment: data.imageAlignment,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(data.icon, size: 20, color: data.accentColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      data.title,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                data.detailDescription,
                style: const TextStyle(fontSize: 14.5, height: 1.55),
              ),
              if (data.subItems.isNotEmpty) ...[
                const SizedBox(height: 14),
                const Text(
                  'Explore Highlights:',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: data.subItems.map((sub) {
                    return ActionChip(
                      label: Text(sub.name),
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _openSpotlightSheet(sub);
                      },
                    );
                  }).toList(),
                ),
              ],
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  if (widget.onNavigate != null)
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        widget.onNavigate!(1);
                      },
                      icon: const Icon(Icons.school_outlined, size: 17),
                      label: const Text('Explore Schools'),
                    ),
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
                      _onInquiry(prefilledTopic: data.title);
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
                  height: 195,
                  width: double.infinity,
                  child: _PhotoSlot(
                    imagePath: item.imagePath,
                    accentColor: item.accentColor,
                    alignment: item.imageAlignment,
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
                  height: 195,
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

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAutoHeroCarousel(),
          const SizedBox(height: 28),

          // Why DeKUT (Includes Diverse Clubs, Eco-Campus, Practical Focus, Community & Graduation Guaranteed)
          _SectionWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeading(
                  eyebrow: 'WHY DEKUT',
                  title: 'What Makes DeKUT Special',
                  subtitle:
                      'Tap any card to learn more, or tap a highlight badge to view its spotlight.',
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
                        mainAxisExtent: 316,
                      ),
                      itemBuilder: (context, index) {
                        final cardData = _whyDekutCards[index];
                        return _WhyDekutCard(
                          data: cardData,
                          isDark: isDark,
                          headingColor: headingColor,
                          mutedColor: mutedColor,
                          onTapCard: () => _openWhyDekutCardSheet(cardData),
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
                                          Colors.black.withValues(alpha: 0.72),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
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
    );
  }

  Widget _buildAutoHeroCarousel() {
    return SizedBox(
      height: 265,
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
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.34),
                            Colors.black.withValues(alpha: 0.62),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 22, 24, 38),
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
                                  fontSize: 30,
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
                                  color: Colors.white,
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
                        color: active ? AppTheme.accentGold : Colors.white70,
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
    required this.onTapCard,
    required this.onSelectSpotlight,
  });

  final _WhyDekutCardData data;
  final bool isDark;
  final Color headingColor;
  final Color mutedColor;
  final VoidCallback onTapCard;
  final ValueChanged<_ClubSpotlight> onSelectSpotlight;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isDark ? AppTheme.darkSurface : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
        ),
      ),
      elevation: isDark ? 0 : 2,
      shadowColor: AppTheme.deepForestGreen.withValues(alpha: 0.08),
      child: InkWell(
        onTap: onTapCard,
        borderRadius: BorderRadius.circular(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(18)),
              child: SizedBox(
                height: 140,
                width: double.infinity,
                child: _PhotoSlot(
                  imagePath: data.imagePath,
                  accentColor: data.accentColor,
                  alignment: data.imageAlignment,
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
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 13,
                              color: mutedColor,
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
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ElevatedButton.icon(
                      onPressed: onApplyOnline,
                      icon: const Icon(Icons.edit_note_rounded, size: 18),
                      label: const Text('Apply Online'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark
                            ? AppTheme.emeraldAccent
                            : AppTheme.primaryGreen,
                        foregroundColor: isDark
                            ? AppTheme.darkBackground
                            : Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: onBookVisit,
                      icon: const Icon(Icons.calendar_month_rounded, size: 18),
                      label: const Text('Book a Visit'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: headingColor,
                        side: BorderSide(
                          color: isDark
                              ? AppTheme.accentGold
                              : AppTheme.primaryGreen,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: onInquiry,
                      icon: const Icon(Icons.mark_email_read_outlined, size: 18),
                      label: const Text('Send Inquiry'),
                      style: TextButton.styleFrom(
                        foregroundColor: isDark
                            ? AppTheme.accentGold
                            : AppTheme.academicBlue,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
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
    this.alignment = Alignment.center,
  });

  final String imagePath;
  final Color accentColor;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      alignment: alignment,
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
                color: Colors.white,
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
                  color: Colors.white,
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
    required this.detailDescription,
    required this.imagePath,
    required this.accentColor,
    required this.icon,
    required this.subItems,
    this.imageAlignment = Alignment.center,
  });

  final String title;
  final String summary;
  final String detailDescription;
  final String imagePath;
  final Color accentColor;
  final IconData icon;
  final List<_ClubSpotlight> subItems;
  final Alignment imageAlignment;
}

class _ClubSpotlight {
  const _ClubSpotlight({
    required this.name,
    required this.tag,
    required this.fullDesc,
    required this.imagePath,
    required this.accentColor,
    this.imageAlignment = Alignment.center,
  });

  final String name;
  final String tag;
  final String fullDesc;
  final String imagePath;
  final Color accentColor;
  final Alignment imageAlignment;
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