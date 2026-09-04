import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({
    required String email,
    required String password,
  });

  Future<UserModel> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
  });

  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Stream<UserModel?> get authStateChanges;
  Future<UserModel> updateProfile({String? displayName, String? photoUrl});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final firebase_auth.FirebaseAuth _firebaseAuth;

  AuthRemoteDataSourceImpl({
    firebase_auth.FirebaseAuth? firebaseAuth,
  }) : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) throw Exception('User not found.');

    return _mapFirebaseUser(user);
  }

  @override
  Future<UserModel> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) throw Exception('Registration failed.');

    await user.updateDisplayName('$firstName $surname');

    return _mapFirebaseUser(user);
  }

  @override
  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;
    return _mapFirebaseUser(user);
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return _firebaseAuth.userChanges().map((user) {
      if (user == null) return null;
      return _mapFirebaseUser(user);
    });
  }

  @override
  Future<UserModel> updateProfile({String? displayName, String? photoUrl}) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) throw Exception('No authenticated user found.');

    if (displayName != null) {
      await user.updateDisplayName(displayName);
    }
    if (photoUrl != null) {
      await user.updatePhotoURL(photoUrl);
    }

    // Refresh the user object to get updated data
    await user.reload();
    final updatedUser = _firebaseAuth.currentUser!;

    return _mapFirebaseUser(updatedUser);
  }

  UserModel _mapFirebaseUser(firebase_auth.User user) {
    String displayName = user.displayName ?? '';

    // Fallback: If no display name, use the email prefix
    if (displayName.isEmpty && user.email != null) {
      displayName = user.email!.split('@').first;
    }

    // If still empty (rare), default to 'User'
    if (displayName.isEmpty) {
      displayName = 'User';
    }

    // Improve splitting: Split by spaces, dots, or underscores
    final nameParts = displayName.split(RegExp(r'[ ._]'));
    final firstName = nameParts.first;
    final surname = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

    return UserModel(
      id: user.uid,
      surname: surname,
      firstName: firstName,
      email: user.email ?? '',
      profileImage: user.photoURL ?? 'https://i.pravatar.cc/150?u=${user.uid}',
    );
  }
}
