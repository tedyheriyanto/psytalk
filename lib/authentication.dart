import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Authentication {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _isInitialized = false;

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await _googleSignIn.initialize();
      _isInitialized = true;
    }
  }

  Future<User?> googleSignIn() async {
    try {
      UserCredential userCredential;

      if (kIsWeb) {
        // Alur login Google khusus untuk Flutter Web
        GoogleAuthProvider authProvider = GoogleAuthProvider();
        userCredential = await _firebaseAuth.signInWithPopup(authProvider);
      } else {
        // Alur login Google untuk Android & iOS (google_sign_in v7+)
        await _ensureInitialized();
        final GoogleSignInAccount googleSignInAccount =
            await _googleSignIn.authenticate();
        final GoogleSignInAuthentication googleSignInAuthentication =
            googleSignInAccount.authentication;

        final AuthCredential authCredential = GoogleAuthProvider.credential(
          idToken: googleSignInAuthentication.idToken,
        );

        userCredential =
            await _firebaseAuth.signInWithCredential(authCredential);
      }

      final User? user = userCredential.user;
      if (user != null) {
        debugPrint('Display Name: ${user.displayName}');
        debugPrint('Email: ${user.email}');
      }

      return user;
    } catch (e) {
      debugPrint('Google Sign-In Error: $e');
      return null;
    }
  }

  Future<void> googleSignOut() async {
    try {
      if (!kIsWeb) {
        await _ensureInitialized();
        await _googleSignIn.signOut();
      }
      await _firebaseAuth.signOut();
    } catch (e) {
      debugPrint('Google Sign-Out Error: $e');
    }
  }
}
