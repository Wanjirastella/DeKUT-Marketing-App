import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class InstitutesScreen extends StatefulWidget {
  const InstitutesScreen({super.key});

  @override
  State<InstitutesScreen> createState() => _InstitutesScreenState();
}

class _InstitutesScreenState extends State<InstitutesScreen> {
  Future<void> _openCourseUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  final List<Map<String, dynamic>> _institutesData = [
    {
      'name': 'Institute of Technical & Professional Studies (ITPS)',
      'icon': Icons.build_circle_outlined,
      'postgrad': <Map<String, String>>[],
      'undergrad': <Map<String, String>>[],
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
      'name': 'Institute of Geomatics, GIS & Remote Sensing (IGGReS)',
      'icon': Icons.map_outlined,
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
      'diploma': <Map<String, String>>[],
    },
    {
      'name': 'Institute of Tourism & Hospitality Management (ITHM)',
      'icon': Icons.hotel_outlined,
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
      'name': 'Institute of Food Bio-Resources Technology (IFBT)',
      'icon': Icons.set_meal_outlined,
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
      'name': 'Institute of Criminology, Forensics & Security Studies (ICFSS)',
      'icon': Icons.local_police_outlined,
      'postgrad': <Map<String, String>>[],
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),
      appBar: AppBar(
        title: const Text(
          'Specialized Institutes',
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
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: _institutesData.length,
        itemBuilder: (context, index) {
          final institute = _institutesData[index];
          final postgrad = (institute['postgrad'] as List).cast<Map<String, String>>();
          final undergrad = (institute['undergrad'] as List).cast<Map<String, String>>();
          final diploma = (institute['diploma'] as List).cast<Map<String, String>>();

          final totalCourses = postgrad.length + undergrad.length + diploma.length;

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
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF006837).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(institute['icon'], color: const Color(0xFF006837), size: 24),
                ),
                title: Text(
                  institute['name'],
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
                  if (postgrad.isNotEmpty)
                    _buildLevelSection(
                      'Postgraduate Programs',
                      postgrad,
                      const Color(0xFF1E88E5),
                    ),
                  if (undergrad.isNotEmpty)
                    _buildLevelSection(
                      'Undergraduate Programs',
                      undergrad,
                      const Color(0xFF006837),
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
          );
        },
      ),
    );
  }

  Widget _buildLevelSection(
      String title, List<Map<String, String>> courses, Color badgeColor) {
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
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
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
              child:
                  const Icon(Icons.open_in_new, size: 14, color: Color(0xFF006837)),
            ),
            onTap: () => _openCourseUrl(course['url']!),
          );
        }),
      ],
    );
  }
}