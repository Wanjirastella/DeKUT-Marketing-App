import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../data/dekut_knowledge_base.dart';

class DynamicSubject {
  String name;
  String? grade;

  DynamicSubject({
    required this.name,
    this.grade,
  });
}

class KcseEvaluatorScreen extends StatefulWidget {
  const KcseEvaluatorScreen({super.key});

  @override
  State<KcseEvaluatorScreen> createState() =>
      _KcseEvaluatorScreenState();
}

class _KcseEvaluatorScreenState extends State<KcseEvaluatorScreen> {
  static const Color primaryGreen = Color(0xFF006837);

  static const String workerUrl =
      'https://dekut-marketing-backend.wanjirastella90.workers.dev/';

  final List<String> _kcseGrades = [
    'A',
    'A-',
    'B+',
    'B',
    'B-',
    'C+',
    'C',
    'C-',
    'D+',
    'D',
    'D-',
    'E',
  ];

  String? _meanGrade;
  String? _mathGrade;
  String? _engGrade;
  String? _physicsGrade;
  String? _chemGrade;

  final List<DynamicSubject> _customSubjects = [];

  String _evaluationResult = '';
  bool _isLoading = false;

  Future<void> _addCustomSubjectDialog() async {
    final subjectNameController = TextEditingController();
    String? selectedGrade;

    try {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
                title: const Text('Add Other Subject'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: subjectNameController,
                      decoration: InputDecoration(
                        labelText:
                            'Subject Name (e.g. Agriculture, Business)',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: selectedGrade,
                      decoration: InputDecoration(
                        labelText: 'Select Grade',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: _kcseGrades.map((grade) {
                        return DropdownMenuItem(
                          value: grade,
                          child: Text(grade),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setDialogState(() {
                          selectedGrade = val;
                        });
                      },
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                    ),
                    onPressed: () {
                      final name =
                          subjectNameController.text.trim();

                      if (name.isNotEmpty &&
                          selectedGrade != null) {
                        setState(() {
                          _customSubjects.add(
                            DynamicSubject(
                              name: name,
                              grade: selectedGrade,
                            ),
                          );
                        });

                        Navigator.pop(dialogContext);
                      }
                    },
                    child: const Text(
                      'Add',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              );
            },
          );
        },
      );
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        subjectNameController.dispose();
      });
    }
  }

  Future<void> _evaluateGrades() async {
    if (_meanGrade == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select your KCSE Mean Grade.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _evaluationResult = 'Evaluating qualifications...';
    });

    final customSubjectText = _customSubjects.isEmpty
        ? 'None'
        : _customSubjects
            .map((s) => '${s.name}: ${s.grade ?? "N/A"}')
            .join(', ');

    final prompt = '''
${DeKUTKnowledgeBase.systemKnowledge}

Student KCSE Performance:
- Mean Grade: $_meanGrade
- Mathematics: ${_mathGrade ?? "Not provided"}
- English / Kiswahili: ${_engGrade ?? "Not provided"}
- Physics: ${_physicsGrade ?? "Not provided"}
- Chemistry / Biology: ${_chemGrade ?? "Not provided"}
- Additional Subjects: $customSubjectText

Instructions:
1. List all DeKUT degree and diploma programmes the student is eligible for based on their subject prerequisites.
2. Recommend the top 3 matching career paths for their grade combination.
3. If they do not qualify for direct degree entry, suggest suitable Diploma or Certificate programmes at DeKUT.
4. Distinguish official admission requirements from general recommendations.
5. Do not invent programme requirements or guarantee admission.
6. Explain where requirements need confirmation from official DeKUT or KUCCPS sources.
''';

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception(
          'Please sign in to use the KCSE Evaluator.',
        );
      }

      final idToken = await user.getIdToken();

      if (idToken == null || idToken.isEmpty) {
        throw Exception(
          'Unable to authenticate your session.',
        );
      }

      final response = await http.post(
        Uri.parse(workerUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $idToken',
        },
        body: jsonEncode({
          'messages': [
            {
              'role': 'user',
              'content': prompt,
            },
          ],
        }),
      );

      if (response.statusCode != 200) {
        debugPrint(
          'Cloudflare KCSE error: '
          '${response.statusCode} ${response.body}',
        );

        throw Exception('AI evaluation request failed.');
      }

      final data = jsonDecode(response.body);

      final String reply =
          data['choices'][0]['message']['content']
              .toString()
              .trim();

      if (reply.isEmpty) {
        throw Exception('The AI returned an empty response.');
      }

      if (!mounted) return;

      setState(() {
        _evaluationResult = reply;
      });
    } catch (e) {
      debugPrint('KCSE Evaluator error: $e');

      if (mounted) {
        _useLocalEvaluator();
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Local fallback rules engine.
  void _useLocalEvaluator() {
    final mg = _meanGrade ?? 'C-';
    final math = _mathGrade ?? 'D';
    final phys = _physicsGrade ?? 'D';

    final sb = StringBuffer();

    sb.writeln(
      '📋 DeKUT Course Evaluation (Local Rules Engine)\n',
    );

    final qualifiesDegree =
        mg.startsWith('A') ||
        mg.startsWith('B') ||
        mg == 'C+';

    if (qualifiesDegree) {
      sb.writeln(
        '✅ Direct Degree Entry Eligible (Mean Grade: $mg)\n',
      );

      sb.writeln('Recommended Degree Programmes:');

      final hasMath =
          math.startsWith('A') ||
          math.startsWith('B') ||
          math == 'C+';

      final hasPhysics =
          phys.startsWith('A') ||
          phys.startsWith('B') ||
          phys == 'C+';

      if (hasMath && hasPhysics) {
        sb.writeln('• BSc. Computer Science');
        sb.writeln('• BSc. Mechatronic Engineering');
        sb.writeln('• BSc. Electrical & Electronic Engineering');
        sb.writeln('• BSc. Civil Engineering');
      } else {
        sb.writeln('• Bachelor of Business Administration');
        sb.writeln('• BSc. Food Science and Technology');
        sb.writeln('• BSc. Information Technology');
      }
    } else {
      sb.writeln(
        '⚠️ Diploma & Certificate Bridging Options '
        '(Mean Grade: $mg)\n',
      );

      sb.writeln('Possible Programmes to Investigate:');
      sb.writeln('• Diploma in Information Technology');
      sb.writeln('• Diploma in Business Administration');
      sb.writeln('• Certificate in Information Technology');
    }

    sb.writeln(
      '\nNote: This is a simplified local evaluation. '
      'Confirm actual programme and subject requirements '
      'with DeKUT before making an application.',
    );

    setState(() {
      _evaluationResult = sb.toString();
    });
  }

  Widget _buildGradeDropdown({
    required String label,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
      items: _kcseGrades.map((grade) {
        return DropdownMenuItem<String>(
          value: grade,
          child: Text(
            grade,
            style: const TextStyle(fontSize: 14),
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'KCSE Course Matcher',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primaryGreen,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Your KCSE Subject Grades:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildGradeDropdown(
                    label: 'Mean Grade',
                    value: _meanGrade,
                    onChanged: (val) {
                      setState(() => _meanGrade = val);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildGradeDropdown(
                    label: 'Mathematics',
                    value: _mathGrade,
                    onChanged: (val) {
                      setState(() => _mathGrade = val);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildGradeDropdown(
                    label: 'English / Kiswahili',
                    value: _engGrade,
                    onChanged: (val) {
                      setState(() => _engGrade = val);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildGradeDropdown(
                    label: 'Physics',
                    value: _physicsGrade,
                    onChanged: (val) {
                      setState(() => _physicsGrade = val);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            _buildGradeDropdown(
              label: 'Chemistry / Biology',
              value: _chemGrade,
              onChanged: (val) {
                setState(() => _chemGrade = val);
              },
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Other Subjects:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: _addCustomSubjectDialog,
                  icon: const Icon(
                    Icons.add,
                    size: 16,
                    color: primaryGreen,
                  ),
                  label: const Text(
                    '+ Add Subject',
                    style: TextStyle(
                      color: primaryGreen,
                      fontSize: 12,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: primaryGreen,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            if (_customSubjects.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _customSubjects.map((sub) {
                  return Chip(
                    label: Text('${sub.name}: ${sub.grade}'),
                    backgroundColor: const Color(0xFFE8F5E9),
                    deleteIcon: const Icon(
                      Icons.close,
                      size: 16,
                    ),
                    onDeleted: () {
                      setState(() {
                        _customSubjects.remove(sub);
                      });
                    },
                  );
                }).toList(),
              )
            else
              const Text(
                'No additional subjects added yet.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed:
                    _isLoading ? null : _evaluateGrades,
                icon: const Icon(
                  Icons.auto_awesome,
                  color: Colors.black87,
                ),
                label: Text(
                  _isLoading
                      ? 'Evaluating Qualification...'
                      : 'Find Eligible Courses with AI',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB800),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            if (_evaluationResult.isNotEmpty) ...[
              const Text(
                'DeKUT Recommendations:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: primaryGreen,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: SelectableText(
                  _evaluationResult,
                  style: const TextStyle(
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}