import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';

/// Handles all Firebase Authentication operations.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Current user (null if not logged in)
  User? get currentUser => _auth.currentUser;

  /// Sign in with email + password
  Future<UserCredential> signInWithEmail(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Create account with email + password, then create Firestore user doc
  Future<UserCredential> signUpWithEmail(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await _createUserDoc(cred.user!);
    return cred;
  }

  /// Sign in with Google, create Firestore doc if new user.
  /// On web: uses Firebase Auth popup (no People API needed).
  /// On mobile: uses google_sign_in package.
  Future<UserCredential> signInWithGoogle() async {
    UserCredential cred;

    if (kIsWeb) {
      // Web: use Firebase Auth's signInWithPopup directly
      final provider = GoogleAuthProvider();
      provider.addScope('email');
      provider.addScope('profile');
      cred = await _auth.signInWithPopup(provider);
    } else {
      // Mobile: use google_sign_in package
      final googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) throw Exception('Google sign-in cancelled');
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      cred = await _auth.signInWithCredential(credential);
    }

    if (cred.additionalUserInfo?.isNewUser ?? false) {
      await _createUserDoc(cred.user!);
    }
    return cred;
  }

  /// Send password reset email
  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  /// Update password (requires reauthentication)
  Future<void> updatePassword(String currentPassword, String newPassword) async {
    final user = _auth.currentUser!;
    final credential = EmailAuthProvider.credential(
      email: user.email!,
      password: currentPassword,
    );
    await user.reauthenticateWithCredential(credential);
    await user.updatePassword(newPassword);
  }

  /// Sign out of both Firebase and Google
  Future<void> signOut() async {
    if (!kIsWeb) {
      await GoogleSignIn().signOut();
    }
    await _auth.signOut();
  }

  /// Get user role from Firestore
  Future<String> getUserRole(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    return doc.data()?['role'] as String? ?? 'user';
  }

  /// Create initial Firestore user document on signup
  Future<void> _createUserDoc(User user) async {
    final docRef = _firestore.collection('users').doc(user.uid);
    final exists = await docRef.get();
    if (!exists.exists) {
      await docRef.set(UserModel(
        uid: user.uid,
        name: user.displayName ?? 'User',
        email: user.email ?? '',
        role: 'user',
        photoUrl: user.photoURL,
        fcmToken: null,
        createdAt: DateTime.now(),
      ).toJson());
    }
  }
}
