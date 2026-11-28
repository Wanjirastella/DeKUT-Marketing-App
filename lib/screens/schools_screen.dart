import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SchoolsScreen extends StatefulWidget {
  const SchoolsScreen({super.key});

  @override
  State<SchoolsScreen> createState() => _SchoolsScreenState();
}

class _SchoolsScreenState extends State<SchoolsScreen> {
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  Future<void> _openCourseUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  final List<Map<String, dynamic>> _schoolsData = [
    {
      'name': 'School of Computer Science & IT',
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
          'title': 'Bachelor of Education Technology in Electrical & Electronic Engineering',
          'url': 'https://soe.dkut.ac.ke/programmes/'
        },
        {
          'title': 'Bachelor of Education Technology in Mechanical Engineering',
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

  List<Map<String, dynamic>> _getFilteredSchools() {
    if (_searchQuery.trim().isEmpty) {
      return _schoolsData;
    }

    final query = _searchQuery.toLowerCase();
    List<Map<String, dynamic>> filteredList = [];

    for (var school in _schoolsData) {
      final schoolNameMatches = school['name'].toString().toLowerCase().contains(query);

      List<Map<String, String>> filterCourses(List<dynamic> courses) {
        return courses
            .cast<Map<String, String>>()
            .where((c) => c['title']!.toLowerCase().contains(query))
            .toList();
      }

      final matchingPhd = filterCourses(school['phd']);
      final matchingPostgrad = filterCourses(school['postgrad']);
      final matchingUndergrad = filterCourses(school['undergrad']);
      final matchingDiploma = filterCourses(school['diploma']);

      final hasCourseMatches = matchingPhd.isNotEmpty ||
          matchingPostgrad.isNotEmpty ||
          matchingUndergrad.isNotEmpty ||
          matchingDiploma.isNotEmpty;

      if (schoolNameMatches || hasCourseMatches) {
        filteredList.add({
          'name': school['name'],
          'icon': school['icon'],
          'phd': schoolNameMatches ? school['phd'] : matchingPhd,
          'postgrad': schoolNameMatches ? school['postgrad'] : matchingPostgrad,
          'undergrad': schoolNameMatches ? school['undergrad'] : matchingUndergrad,
          'diploma': schoolNameMatches ? school['diploma'] : matchingDiploma,
          'autoExpand': hasCourseMatches && !schoolNameMatches,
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
              colors: [Color(0xFF004D25), Color(0xFF006837), Color(0xFF008A48)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search schools or courses (e.g., CS, BBA)...',
                hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF006837)),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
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
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Color(0xFFC8E6C9), width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Color(0xFF006837), width: 2),
                ),
              ),
              onChanged: (val) {
                setState(() {
                  _searchQuery = val;
                });
              },
            ),
          ),
          Expanded(
            child: filteredSchools.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'No schools or courses match "$_searchQuery"',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    itemCount: filteredSchools.length,
                    itemBuilder: (context, index) {
                      final school = filteredSchools[index];
                      final phd = (school['phd'] as List).cast<Map<String, String>>();
                      final postgrad = (school['postgrad'] as List).cast<Map<String, String>>();
                      final undergrad = (school['undergrad'] as List).cast<Map<String, String>>();
                      final diploma = (school['diploma'] as List).cast<Map<String, String>>();

                      final totalCourses =
                          phd.length + postgrad.length + undergrad.length + diploma.length;
                      final bool autoExpand = school['autoExpand'] ?? false;

                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF006837).withValues(alpha: 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(
                            color: const Color(0xFF006837).withValues(alpha: 0.12),
                            width: 1,
                          ),
                        ),
                        child: Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            key: Key('${school['name']}_$_searchQuery'),
                            initiallyExpanded: autoExpand || _searchQuery.isNotEmpty,
                            leading: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF006837).withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(school['icon'], color: const Color(0xFF006837), size: 24),
                            ),
                            title: Text(
                              school['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xFF1B3B2B),
                              ),
                            ),
                            subtitle: Text(
                              '$totalCourses Courses Available',
                              style: const TextStyle(
                                color: Color(0xFF006837),
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            children: [
                              if (phd.isNotEmpty)
                                _buildLevelSection('PhD / Doctorate Programs', phd, const Color(0xFF8E24AA)),
                              if (postgrad.isNotEmpty)
                                _buildLevelSection('Postgraduate / Masters Programs', postgrad, const Color(0xFF1E88E5)),
                              if (undergrad.isNotEmpty)
                                _buildLevelSection('Undergraduate Programs', undergrad, const Color(0xFF006837)),
                              if (diploma.isNotEmpty)
                                _buildLevelSection('Diploma Programs', diploma, const Color(0xFFE65100)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelSection(String title, List<Map<String, String>> courses, Color badgeColor) {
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
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
            title: Text(
              course['title']!,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            trailing: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF006837).withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.open_in_new, size: 14, color: Color(0xFF006837)),
            ),
            onTap: () => _openCourseUrl(course['url']!),
          );
        }),
      ],
    );
  }
}