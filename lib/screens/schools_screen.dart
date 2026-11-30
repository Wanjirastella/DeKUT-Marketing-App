import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SchoolsScreen extends StatefulWidget {
  const SchoolsScreen({super.key});

  @override
  State<SchoolsScreen> createState() => _SchoolsScreenState();
}

class _SchoolsScreenState extends State<SchoolsScreen> {
  static const Color _forestGreen = Color(0xFF005A2B);
  static const Color _primaryGreen = Color(0xFF006837);
  static const Color _emerald = Color(0xFF10B981);
  static const Color _gold = Color(0xFFD4AF37);
  static const Color _blue = Color(0xFF1E88E5);

  String _searchQuery = '';
  String _selectedLevel = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List _levelFilters = const [
    'All',
    'PhD',
    'Masters',
    'Undergraduate',
    'Diploma',
  ];

  final List _schoolsData = [
    {
      'name': 'School of Computer Science & IT',
      'tagline':
          'Computing, software development, data science, and cybersecurity.',
      'image': 'assets/images/club_tech.jpg',
      'alignment': Alignment(0, -0.25),
      'accent': _blue,
      'icon': Icons.code,
      'phd': [
        {
          'title': 'PhD in Computer Science',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
      ],
      'postgrad': [
        {
          'title': 'Master of Science in Data Science',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Master of Science in Cyber Security',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Master of Science in Computer Science',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
      ],
      'undergrad': [
        {
          'title': 'Bachelor of Science in Computer Science',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Bachelor of Science in Information Technology',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Bachelor of Business Information Technology',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Bachelor of Science in Data Science and Analytics',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Bachelor of Science in Computer Security and Forensics',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
      ],
      'diploma': [
        {
          'title': 'Diploma in Information Technology',
          'url': 'https://csit.dkut.ac.ke/programmes/'
        },
      ]
    },
    {
      'name': 'School of Engineering',
      'tagline':
          'Practical civil, mechanical, electrical, mechatronic, and telecom engineering.',
      'image': 'assets/images/why_practical.jpg',
      'alignment': Alignment(0, -0.2),
      'accent': _primaryGreen,
      'icon': Icons.precision_manufacturing,
      'phd': [
        {
          'title': 'PhD in Mechanical Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'PhD in Civil Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
      ],
      'postgrad': [
        {
          'title': 'MSc in Advanced Manufacturing & Automation Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'MSc in Machine Tools Design & Manufacturing Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'MSc in Telecommunication Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'MSc in Civil Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
      ],
      'undergrad': [
        {
          'title': 'BSc in Civil Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'BSc in Mechanical Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'BSc in Electrical & Electronic Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'BSc in Mechatronic Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'BSc in Chemical Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'BSc in Telecommunication & Information Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Bachelor of Education Technology in Civil Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title':
              'Bachelor of Education Technology in Electrical & Electronic Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title':
              'Bachelor of Education Technology in Mechanical Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
      ],
      'diploma': [
        {
          'title': 'Diploma in Building Technology',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
      ]
    },
    {
      'name': 'School of Science',
      'tagline':
          'Applied chemistry, actuarial science, industrial mathematics, and leather technology.',
      'image': 'assets/images/tour_library.jpg',
      'alignment': Alignment.center,
      'accent': _emerald,
      'icon': Icons.science,
      'phd': [
        {
          'title': 'PhD in Chemistry',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
      ],
      'postgrad': [
        {
          'title': 'MSc in Chemistry',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
        {
          'title': 'MSc in Industrial Mathematics',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
        {
          'title': 'MSc in Leather Technology',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
      ],
      'undergrad': [
        {
          'title': 'BSc in Industrial Chemistry',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
        {
          'title': 'BSc in Leather Technology',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
        {
          'title': 'BSc in Actuarial Science',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
        {
          'title': 'BSc in Polymer Chemistry',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
      ],
      'diploma': [
        {
          'title': 'Diploma in Leather Technology',
          'url': 'https://sos.dkut.ac.ke/332-2/'
        },
      ]
    },
    {
      'name': 'School of Business Management & Economics',
      'tagline':
          'Business administration, finance, supply chain, analytics, and economics.',
      'image': 'assets/images/club_marketing.jpg',
      'alignment': Alignment(0, -0.25),
      'accent': _gold,
      'icon': Icons.analytics,
      'phd': [
        {
          'title': 'PhD in Business Administration & Management',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'PhD in Operations and Supply Chain Management',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
      ],
      'postgrad': [
        {
          'title': 'Master in Business Administration (MBA)',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Master of Science Business Analytics',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Master of Science in Supply Chain Management',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Master of Science in Project Management',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Master of Science in Economics',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
      ],
      'undergrad': [
        {
          'title': 'BSc in Business Administration',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'BSc in Purchasing & Supplies Management',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'BSc in Accounting & Finance',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
      ],
      'diploma': [
        {
          'title': 'Diploma in Business Administration',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Diploma in Purchasing & Supplies Management',
          'url': 'https://sbme.dkut.ac.ke/programmes/'
        },
      ]
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openCourseUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  List _getFilteredSchools() {
    final query = _searchQuery.trim().toLowerCase();
    final List filteredList = [];

    for (final school in _schoolsData) {
      final schoolNameMatches = query.isNotEmpty &&
          school['name'].toString().toLowerCase().contains(query);

      List filterCourses(List courses, String levelKey) {
        if (_selectedLevel != 'All' && _selectedLevel != levelKey) {
          return const [];
        }
        if (query.isEmpty || schoolNameMatches) {
          return courses;
        }
        return courses
            .where((c) => c['title'].toString().toLowerCase().contains(query))
            .toList();
      }

      final matchingPhd = filterCourses(school['phd'] as List, 'PhD');
      final matchingPostgrad =
          filterCourses(school['postgrad'] as List, 'Masters');
      final matchingUndergrad =
          filterCourses(school['undergrad'] as List, 'Undergraduate');
      final matchingDiploma =
          filterCourses(school['diploma'] as List, 'Diploma');

      final totalMatches = matchingPhd.length +
          matchingPostgrad.length +
          matchingUndergrad.length +
          matchingDiploma.length;

      if (totalMatches > 0) {
        filteredList.add({
          'name': school['name'],
          'tagline': school['tagline'],
          'image': school['image'],
          'alignment': school['alignment'],
          'accent': school['accent'],
          'icon': school['icon'],
          'phd': matchingPhd,
          'postgrad': matchingPostgrad,
          'undergrad': matchingUndergrad,
          'diploma': matchingDiploma,
          'autoExpand': query.isNotEmpty || _selectedLevel != 'All',
        });
      }
    }

    return filteredList;
  }

  @override
  Widget build(BuildContext context) {
    final filteredSchools = _getFilteredSchools();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),
      appBar: AppBar(
        title: const Text(
          'Academic Schools',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [_forestGreen, _primaryGreen, Color(0xFF008A48)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                    children: [
                      TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText:
                              'Search schools or courses (e.g., CS, BBA)...',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14,
                          ),
                          prefixIcon:
                              const Icon(Icons.search, color: _primaryGreen),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear,
                                      color: Colors.grey),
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
                          children: _levelFilters.map((level) {
                            final levelText = level.toString();
                            final selected = _selectedLevel == levelText;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(levelText),
                                selected: selected,
                                onSelected: (_) =>
                                    setState(() => _selectedLevel = levelText),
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
                if (filteredSchools.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 48),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No schools or courses match "$_searchQuery"',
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
                    itemCount: filteredSchools.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final school = filteredSchools[index] as Map;
                      final phd = school['phd'] as List;
                      final postgrad = school['postgrad'] as List;
                      final undergrad = school['undergrad'] as List;
                      final diploma = school['diploma'] as List;

                      final totalCourses = phd.length +
                          postgrad.length +
                          undergrad.length +
                          diploma.length;
                      final bool autoExpand = school['autoExpand'] == true;
                      final Color accent = school['accent'] as Color;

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
                              SizedBox(
                                height: 135,
                                width: double.infinity,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(
                                      school['image'].toString(),
                                      fit: BoxFit.cover,
                                      alignment:
                                          school['alignment'] as Alignment,
                                      errorBuilder: (_, __, ___) =>
                                          ColoredBox(
                                        color: accent.withValues(alpha: 0.35),
                                      ),
                                    ),
                                    DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.black.withValues(alpha: 0.15),
                                            Colors.black.withValues(alpha: 0.65),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 14,
                                      right: 14,
                                      bottom: 10,
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 17,
                                            backgroundColor: Colors.white
                                                .withValues(alpha: 0.92),
                                            child: Icon(
                                              school['icon'] as IconData,
                                              color: _primaryGreen,
                                              size: 18,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              school['tagline'].toString(),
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
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              '$totalCourses Courses',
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
                              ),
                              Theme(
                                data: Theme.of(context)
                                    .copyWith(dividerColor: Colors.transparent),
                                child: ExpansionTile(
                                  key: Key(
                                    '${school['name']}_$_searchQuery$_selectedLevel',
                                  ),
                                  initiallyExpanded:
                                      autoExpand || _searchQuery.isNotEmpty,
                                  title: Text(
                                    school['name'].toString(),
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
                                    if (phd.isNotEmpty)
                                      _buildLevelSection(
                                        'PhD / Doctorate Programs',
                                        phd,
                                        const Color(0xFF8E24AA),
                                      ),
                                    if (postgrad.isNotEmpty)
                                      _buildLevelSection(
                                        'Postgraduate / Masters Programs',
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
                                        'Diploma Programs',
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