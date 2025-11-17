import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final CollectionReference _users =
  FirebaseFirestore.instance.collection('users');

  Stream<User?> get authState => _auth.authStateChanges();

  Future<UserCredential> signInWithGoogle() async { //Autentica usuário e salva dados no firestore
    if (kIsWeb) { //WEB
      final provider = GoogleAuthProvider()
        ..setCustomParameters({'prompt': 'select_account'});
      final cred = await _auth.signInWithPopup(provider);
      await _ensureUserDoc(cred.user!); //cria ou atualiza
      return cred; //ok
    } else {
      // Android/iOS
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        throw Exception('Login cancelado pelo usuário');
      }
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );
      final cred = await _auth.signInWithCredential(credential);
      await _ensureUserDoc(cred.user!);
      return cred;
    }
  }

  Future<void> signOut() async {
    if (!kIsWeb) {
      try { await GoogleSignIn().signOut(); } catch (_) {}
    }
    await _auth.signOut();
  }

  Future<void> _ensureUserDoc(User u) async {
    final ref = _users.doc(u.uid);
    final snap = await ref.get();
    final base = {
      'email': u.email,
      'name': u.displayName,
      'photoURL': u.photoURL,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (!snap.exists) {
      await ref.set({
        ...base,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      await ref.set(base, SetOptions(merge: true));
    }
  }
}
