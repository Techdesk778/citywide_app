import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:citywide_dev/core/failures/failure.dart';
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
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final userModel = await remoteDataSource.login(
        email: email,
        password: password,
      );

      await _persistUserLocally(userModel);
      return Right(userModel);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    try {
      final userModel = await remoteDataSource.signUp(
        surname: surname,
        firstName: firstName,
        email: email,
        password: password,
        phoneNumber: phoneNumber,
      );

      await _persistUserLocally(userModel);
      return Right(userModel);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      await secureStorage.delete(key: _userKey);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail(String email) async {
    final firebaseAuth = firebase_auth.FirebaseAuth.instance;
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
      return const Right(null);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges => remoteDataSource.authStateChanges;

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      // 1. Check secure storage first
      final savedUser = await secureStorage.read(key: _userKey);
      if (savedUser != null) {
        try {
          return Right(UserModel.fromJson(jsonDecode(savedUser)));
        } catch (_) {
          await secureStorage.delete(key: _userKey);
        }
      }

      // 2. Fallback to Remote
      final user = await remoteDataSource.getCurrentUser();
      return Right(user);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({String? displayName, String? photoUrl}) async {
    try {
      final userModel = await remoteDataSource.updateProfile(
        displayName: displayName,
        photoUrl: photoUrl,
      );
      await _persistUserLocally(userModel);
      return Right(userModel);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Failure _handleAuthException(firebase_auth.FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return const ServerFailure('Email not found.');
      case 'wrong-password':
        return const ServerFailure('Wrong password provided.');
      case 'email-already-in-use':
        return const ServerFailure('The account already exists for that email.');
      case 'invalid-email':
        return const ServerFailure('The email address is not valid.');
      case 'weak-password':
        return const ServerFailure('The password provided is too weak.');
      case 'user-disabled':
        return const ServerFailure('This user account has been disabled.');
      case 'too-many-requests':
        return const ServerFailure('Too many requests. Try again later.');
      default:
        return ServerFailure(e.message ?? 'An unknown authentication error occurred.');
    }
  }

  Future<void> _persistUserLocally(UserModel user) async {
    await secureStorage.write(
      key: _userKey,
      value: jsonEncode(user.toJson()),
    );
  }
}
