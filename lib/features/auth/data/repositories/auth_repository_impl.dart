import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repo/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FlutterSecureStorage _secureStorage;

  // Key for secure storage
  static const String _userKey = 'secure_user_data';

  AuthRepositoryImpl({
    firebase_auth.FirebaseAuth? firebaseAuth,
    FlutterSecureStorage? secureStorage,
  })  : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance,
        _secureStorage = secureStorage ?? const FlutterSecureStorage();

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) throw Exception('Login failed.');

      final nameParts = (user.displayName ?? '').split(' ');
      final userModel = UserModel(
        id: user.uid,
        surname: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
        firstName: nameParts.isNotEmpty ? nameParts.first : '',
        email: user.email ?? '',
      );

      // Securely persist user data
      await _persistUserLocally(userModel);
      return userModel;
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred during login.');
    }
  }

  @override
  Future<UserEntity> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) throw Exception('Registration failed.');

      await user.updateDisplayName('$firstName $surname');

      final userModel = UserModel(
        id: user.uid,
        surname: surname,
        firstName: firstName,
        email: user.email ?? '',
      );

      await _persistUserLocally(userModel);
      return userModel;
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred during sign up.');
    }
  }

  @override
  Future<void> logout() async {
    await _firebaseAuth.signOut();
    await _secureStorage.delete(key: _userKey);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred while sending reset email.');
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((user) {
      if (user == null) return null;

      final nameParts = (user.displayName ?? '').split(' ');
      return UserModel(
        id: user.uid,
        surname: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
        firstName: nameParts.isNotEmpty ? nameParts.first : '',
        email: user.email ?? '',
      );
    });
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    // 1. Check secure storage first for high-security fintech flow
    final savedUser = await _secureStorage.read(key: _userKey);
    if (savedUser != null) {
      try {
        return UserModel.fromJson(jsonDecode(savedUser));
      } catch (_) {
        await _secureStorage.delete(key: _userKey);
      }
    }

    // 2. Fallback to Firebase session
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;

    final nameParts = (user.displayName ?? '').split(' ');
    final userModel = UserModel(
      id: user.uid,
      surname: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
      firstName: nameParts.isNotEmpty ? nameParts.first : '',
      email: user.email ?? '',
    );

    await _persistUserLocally(userModel);
    return userModel;
  }

  Exception _handleAuthException(firebase_auth.FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return Exception('Email not found.');
      case 'wrong-password':
        return Exception('Wrong password provided.');
      case 'email-already-in-use':
        return Exception('The account already exists for that email.');
      case 'invalid-email':
        return Exception('The email address is not valid.');
      case 'weak-password':
        return Exception('The password provided is too weak.');
      case 'user-disabled':
        return Exception('This user account has been disabled.');
      case 'too-many-requests':
        return Exception('Too many requests. Try again later.');
      default:
        return Exception(e.message ?? 'An unknown authentication error occurred.');
    }
  }

  Future<void> _persistUserLocally(UserModel user) async {
    await _secureStorage.write(
      key: _userKey,
      value: jsonEncode(user.toJson()),
    );
  }
}