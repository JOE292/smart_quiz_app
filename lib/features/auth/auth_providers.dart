import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/models/app_user.dart';
import 'auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(FirebaseAuth.instance, FirebaseFirestore.instance);
});

/// Who is logged in. Null means nobody.
///
/// The router listens to this and opens the right page by itself, so screens
/// never need to navigate after a login or a logout.
final sessionProvider = AsyncNotifierProvider<SessionNotifier, AppUser?>(
  SessionNotifier.new,
);

class SessionNotifier extends AsyncNotifier<AppUser?> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  Future<AppUser?> build() => _repository.currentUser();

  Future<void> logIn({required String email, required String password}) async {
    state = AsyncData(
      await _repository.logIn(email: email, password: password),
    );
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    state = AsyncData(
      await _repository.signUp(
        name: name,
        email: email,
        password: password,
        role: role,
      ),
    );
  }

  Future<void> logOut() async {
    await _repository.logOut();
    state = const AsyncData(null);
  }
}
