import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ShortCoursesScreen extends StatelessWidget {
  const ShortCoursesScreen({super.key});

  Future<void> _openCourseUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  final List<Map<String, String>> _shortCourses = const [
    {
      'title': 'Siemens Mechatronics Systems Certification',
      'category': 'Engineering & Automation',
      'duration': '3 Months (On-Campus / Lab)',
      'url': 'https://siemens.dkut.ac.ke/',
    },
    {
      'title': 'Data Science & Machine Learning Boot Camp',
      'category': 'Computing & AI',
      'duration': '8 Weeks (Hybrid)',
      'url': 'https://cedrecs.dkut.ac.ke/programmes.php',
    },
    {
      'title': 'CCNA (Cisco Certified Network Associate)',
      'category': 'Networking & IT Security',
      'duration': '4 Months (Evening / Weekend)',
      'url': 'https://cedrecs.dkut.ac.ke/programmes.php',
    },
    {
      'title': 'Coffee Processing & Quality Control',
      'category': 'Agriculture & Bio-Resources',
      'duration': '2 Weeks (Practical Workshops)',
      'url': 'https://ifbt.dkut.ac.ke/',
    },
    {
      'title': 'Renewable Energy & Solar PV Installation',
      'category': 'Green Energy',
      'duration': '1 Month (On-Campus Hands-on)',
      'url': 'https://itps.dkut.ac.ke/programmes/',
    },
    {
      'title': 'Huawei Certified ICT Associate (HCIA)',
      'category': 'Networking & Cloud',
      'duration': '2 Months (Online / Hybrid)',
      'url': 'https://cedrecs.dkut.ac.ke/programmes.php',
    },
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF006837);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),
      appBar: AppBar(
        title: const Text(
          'Professional Short Courses',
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
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        itemCount: _shortCourses.length,
        itemBuilder: (context, index) {
          final course = _shortCourses[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12.0),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F6F3),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: primaryGreen.withValues(alpha: 0.12),
                width: 1,
              ),
            ),
            child: InkWell(
              onTap: () => _openCourseUrl(course['url']!),
              child: Row(
                children: [
                  // Badge Icon
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFB800),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.workspace_premium,
                      color: Colors.black87,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Title and Meta
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.5,
                            color: Color(0xFF1B3B2B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${course['category']} • ${course['duration']}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Direct Circular External Arrow Button
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: primaryGreen.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.open_in_new,
                      size: 14,
                      color: primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}