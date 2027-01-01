import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../shared/models/app_user.dart';

/// The only place that talks to Firebase about accounts. Screens must use
/// `sessionProvider` instead.
class AuthRepository {
  AuthRepository(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  /// Firestore keeps waiting when it cannot be reached, so stop after this.
  static const _timeout = Duration(seconds: 20);

  /// The person who is already logged in on this phone, or null.
  Future<AppUser?> currentUser() async {
    try {
      final user = await _auth.authStateChanges().first;
      return user == null ? null : await _loadProfile(user.uid);
    } catch (error) {
      debugPrint('Could not restore the login: $error');
      return null;
    }
  }

  Future<AppUser> logIn({
    required String email,
    required String password,
  }) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    try {
      final profile = await _loadProfile(result.user!.uid);
      if (profile == null) throw const MissingProfileException();
      return profile;
    } catch (_) {
      await _auth.signOut();
      rethrow;
    }
  }

  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = result.user!;
    final profile = AppUser(
      uid: user.uid,
      name: name,
      // Firebase may change capital letters, and the rules compare the two.
      email: user.email ?? email,
      role: role,
    );
    try {
      await _userDoc(user.uid).set({
        ...profile.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(_timeout);
      return profile;
    } catch (_) {
      // Without a profile the account is unusable, so remove it. The person
      // can then sign up again with the same email.
      try {
        await user.delete();
      } catch (_) {
        await _auth.signOut();
      }
      rethrow;
    }
  }

  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error) {
      // Do not reveal whether an email has an account.
      if (error.code != 'user-not-found') rethrow;
    }
  }

  Future<void> logOut() => _auth.signOut();

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) {
    return _firestore.collection('users').doc(uid);
  }

  Future<AppUser?> _loadProfile(String uid) async {
    final doc = await _userDoc(uid).get().timeout(_timeout);
    final data = doc.data();
    return data == null ? null : AppUser.fromMap(uid, data);
  }
}

/// The account exists, but its `users/{uid}` document does not.
class MissingProfileException implements Exception {
  const MissingProfileException();
}

/// Turns an error into a short message for the person using the app.
String authErrorMessage(Object error) {
  // Shows the full error in the VS Code terminal.
  debugPrint('Auth error: $error');

  if (error is TimeoutException) {
    return 'Could not reach the database. Check your internet.';
  }
  if (error is MissingProfileException) {
    return 'This account has no profile. Please sign up with another email.';
  }
  if (error is! FirebaseException) {
    return 'Something went wrong. Please try again.';
  }
  if ((error.message ?? '').contains('CONFIGURATION_NOT_FOUND')) {
    return 'Email login is not turned on in Firebase yet.';
  }
  return switch (error.code) {
    'email-already-in-use' => 'This email already has an account.',
    'invalid-email' => 'Enter a valid email.',
    'weak-password' => 'Choose a stronger password.',
    'invalid-credential' ||
    'wrong-password' ||
    'user-not-found' =>
      'Wrong email or password.',
    'user-disabled' => 'This account has been turned off.',
    'too-many-requests' => 'Too many tries. Please wait and try again.',
    'network-request-failed' ||
    'unavailable' =>
      'No connection. Check your internet.',
    'operation-not-allowed' => 'Email login is not turned on in Firebase yet.',
    'permission-denied' => 'The Firestore rules are not published yet.',
    _ => 'Something went wrong. Please try again.',
  };
}
