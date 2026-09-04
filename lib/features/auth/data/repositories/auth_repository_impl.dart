import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:citywide_dev/core/network/network_info.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repo/auth_repository.dart';
import '../datasources/auth_api_data_source.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthApiDataSource apiDataSource;
  final NetworkInfo networkInfo;
  final FlutterSecureStorage secureStorage;

  // Key for secure storage
  static const String _userKey = 'secure_user_data';

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.apiDataSource,
    required this.networkInfo,
    required this.secureStorage,
  });

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      // COORDINATION POINT:
      // By default, we use Firebase (remoteDataSource).
      // If you want to switch to your custom REST API, use apiDataSource.
      
      /* 
      // EXAMPLE: Using Custom REST API instead of Firebase
      final userModel = await apiDataSource.login(
        email: email, 
        password: password,
      );
      */

      // Current Implementation (Firebase)
      final userModel = await remoteDataSource.login(
        email: email,
        password: password,
      );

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
      // COORDINATION POINT:
      /*
      // EXAMPLE: Calling custom API after Firebase success
      final firebaseUser = await remoteDataSource.signUp(...);
      await apiDataSource.signUp(surname: surname, ...);
      return firebaseUser;
      */

      final userModel = await remoteDataSource.signUp(
        surname: surname,
        firstName: firstName,
        email: email,
        password: password,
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
    await remoteDataSource.logout();
    await secureStorage.delete(key: _userKey);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    // This is usually a Firebase-only task
    final firebaseAuth = firebase_auth.FirebaseAuth.instance;
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred while sending reset email.');
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges => remoteDataSource.authStateChanges;

  @override
  Future<UserEntity?> getCurrentUser() async {
    // 1. Check secure storage first
    final savedUser = await secureStorage.read(key: _userKey);
    if (savedUser != null) {
      try {
        return UserModel.fromJson(jsonDecode(savedUser));
      } catch (_) {
        await secureStorage.delete(key: _userKey);
      }
    }

    // 2. Fallback to Remote
    return await remoteDataSource.getCurrentUser();
  }

  @override
  Future<UserEntity> updateProfile({String? displayName, String? photoUrl}) async {
    try {
      final userModel = await remoteDataSource.updateProfile(
        displayName: displayName,
        photoUrl: photoUrl,
      );
      await _persistUserLocally(userModel);
      return userModel;
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An unexpected error occurred while updating profile.');
    }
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
    await secureStorage.write(
      key: _userKey,
      value: jsonEncode(user.toJson()),
    );
  }
}
