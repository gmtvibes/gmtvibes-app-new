import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
class FirestoreService {
  static final _auth = FirebaseAuth.instance;
  static final _db = FirebaseFirestore.instance;
  static Future<void> createUser() async {
    if (Firebase.apps.isEmpty) {
      debugPrint('Skipping Firestore user creation: Firebase is not initialized.');
      return;
    }
    var user = _auth.currentUser;
    if (user == null) user = (await _auth.signInAnonymously()).user;
    final doc = _db.collection('users').doc(user!.uid);
    final snap = await doc.get();
    if (!snap.exists) {
      await doc.set({
        'createdAt': FieldValue.serverTimestamp(),
        'points': 0,
        'level': 1,
        'streak': 0,
        'badges': ['badge_welcome']
      });
    }
  }
}
