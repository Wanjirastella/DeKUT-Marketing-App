import 'package:flutter/material.dart';

class FAQsScreen extends StatelessWidget {
  const FAQsScreen({super.key});

  final List<Map<String, String>> _faqs = const [
    {
      'question': 'How do I apply for undergraduate programs?',
      'answer': 'You can apply online via the official DeKUT portal (onlineapplications.dkut.ac.ke) or through KUCCPS placement during the revision window.'
    },
    {
      'question': 'Where is Dedan Kimathi University located?',
      'answer': 'The Main Campus is located 6 km from Nyeri town along the Nyeri-Nyahururu highway.'
    },
    {
      'question': 'Are accommodation facilities available on campus?',
      'answer': 'Yes, DeKUT offers limited internal hostels. Additionally, there are numerous university-approved private student accommodations surrounding the campus.'
    },
    {
      'question': 'Does DeKUT offer financial aid or scholarships?',
      'answer': 'Students can apply for Higher Education Financing (HEF/HELB) loans and scholarships, as well as DeKUT internal bursary programs.'
    },
    {
      'question': 'How can I schedule a physical campus visit?',
      'answer': 'You can book a tour directly using the "Book a Campus Visit" button on the Home screen or contact the Admissions Office.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Frequently Asked Questions'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _faqs.length,
        itemBuilder: (context, index) {
          final faq = _faqs[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ExpansionTile(
              leading: const Icon(Icons.help_outline, color: Color(0xFF006837)),
              title: Text(
                faq['question']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
                  child: Text(
                    faq['answer']!,
                    style: TextStyle(color: Colors.grey.shade800, height: 1.4),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}