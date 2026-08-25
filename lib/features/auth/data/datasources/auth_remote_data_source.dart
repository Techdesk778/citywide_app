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
    // REST API / Dio Integration Point:
    // final response = await dio.post('/auth/login', data: {'email': email, 'password': password});
    // return UserModel.fromJson(response.data);

    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) throw Exception('User not found.');

    final nameParts = (user.displayName ?? '').split(' ');
    final firstName = nameParts.isNotEmpty ? nameParts.first : '';
    final surname = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

    return UserModel(
      id: user.uid,
      surname: surname,
      firstName: firstName,
      email: user.email ?? '',
    );
  }

  @override
  Future<UserModel> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
  }) async {
    // REST API / Dio Integration Point:
    // final response = await dio.post('/auth/signup', data: {'surname': surname, ...});
    // return UserModel.fromJson(response.data);

    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) throw Exception('Registration failed.');

    await user.updateDisplayName('$firstName $surname');

    return UserModel(
      id: user.uid,
      surname: surname,
      firstName: firstName,
      email: user.email ?? '',
    );
  }

  @override
  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;

    final nameParts = (user.displayName ?? '').split(' ');
    final firstName = nameParts.isNotEmpty ? nameParts.first : '';
    final surname = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

    return UserModel(
      id: user.uid,
      surname: surname,
      firstName: firstName,
      email: user.email ?? '',
    );
  }
}