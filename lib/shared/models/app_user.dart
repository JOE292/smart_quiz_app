/// The two kinds of account. The names are saved in Firestore, so do not
/// rename them.
enum UserRole { student, teacher }

/// A person's profile, saved in Firestore at `users/{uid}`.
class AppUser {
  const AppUser({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
  });

  factory AppUser.fromMap(String uid, Map<String, dynamic> data) {
    return AppUser(
      uid: uid,
      name: data['name'] as String,
      email: data['email'] as String,
      role: UserRole.values.byName(data['role'] as String),
    );
  }

  final String uid;
  final String name;
  final String email;
  final UserRole role;

  Map<String, dynamic> toMap() {
    return {'name': name, 'email': email, 'role': role.name};
  }
}
