
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirestoreTestScreen extends StatefulWidget {
  const FirestoreTestScreen({super.key});

  @override
  State<FirestoreTestScreen> createState() =>
      _FirestoreTestScreenState();
}

class _FirestoreTestScreenState
    extends State<FirestoreTestScreen> {
  bool _isLoading = false;
  String _message = 'Ready to test Firestore.';

  Future<void> _testFirestore() async {
    setState(() {
      _isLoading = true;
      _message = 'Connecting to Firestore...';
    });

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception(
          'Please log in before testing Firestore.',
        );
      }

      final document = FirebaseFirestore.instance
          .collection('connection_tests')
          .doc(user.uid);

      await document.set({
        'status': 'connected',
        'message': 'Discover DeKUT Firestore test',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final snapshot = await document.get();

      if (!snapshot.exists) {
        throw Exception(
          'The test document could not be read.',
        );
      }

      if (!mounted) return;

      setState(() {
        _message =
            'Success! Firestore saved and retrieved data.';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _message = 'Test failed: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firestore Connection Test'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.cloud_done_outlined,
                size: 72,
                color: Color(0xFF006837),
              ),
              const SizedBox(height: 20),
              const Text(
                'Discover DeKUT Database',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _message,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed:
                    _isLoading ? null : _testFirestore,
                icon: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.sync),
                label: Text(
                  _isLoading
                      ? 'Testing...'
                      : 'Test Firestore Connection',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
