
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SubmissionService {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static Future<void> submitCampusVisit({
    required String institutionName,
    required int studentCount,
    required DateTime visitDate,
    required String reason,
  }) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please log in before submitting a campus visit request.');
    }

    await _firestore.collection('campus_visits').add({
      'institutionName': institutionName.trim(),
      'studentCount': studentCount,
      'visitDate': Timestamp.fromDate(visitDate),
      'reason': reason.trim(),
      'submittedAt': FieldValue.serverTimestamp(),
      'status': 'pending',
      'submittedBy': user.uid,
    });
  }

  static Future<void> submitEnquiry({
    required String fullName,
    required String email,
    required String phone,
    required String category,
    required String subject,
    required String message,
  }) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please log in before submitting an enquiry.');
    }

    await _firestore.collection('enquiries').add({
      'fullName': fullName.trim(),
      'email': email.trim(),
      'phone': phone.trim(),
      'category': category,
      'subject': subject.trim(),
      'message': message.trim(),
      'submittedAt': FieldValue.serverTimestamp(),
      'status': 'pending',
      'submittedBy': user.uid,
    });
  }
}
