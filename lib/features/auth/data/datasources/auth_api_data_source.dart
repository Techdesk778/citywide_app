import 'package:citywide_dev/core/network/dio_client.dart';
import '../models/user_model.dart';

abstract class AuthApiDataSource {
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
}

class AuthApiDataSourceImpl implements AuthApiDataSource {
  final DioClient _dioClient;

  AuthApiDataSourceImpl(this._dioClient);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      // EXAMPLE API INTEGRATION:
      // When your backend is ready, uncomment the lines below:
      /*
      final response = await _dioClient.post(
        '/api/v1/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );
      
      // Parse the response using our new AuthResponseModel
      final authResponse = AuthResponseModel.fromJson(response.data);
      
      if (authResponse.status == 'success' && authResponse.user != null) {
        // You might also want to save the token here using secure storage
        return authResponse.user!;
      } else {
        throw Exception(authResponse.message);
      }
      */

      // Temporary placeholder to prevent errors until API is live
      throw Exception('API Login not yet implemented. Using Firebase instead.');
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel> signUp({
    required String surname,
    required String firstName,
    required String email,
    required String password,
  }) async {
    try {
      // EXAMPLE API INTEGRATION:
      /*
      final response = await _dioClient.post(
        '/api/v1/auth/signup',
        data: {
          'surname': surname,
          'firstName': firstName,
          'email': email,
          'password': password,
        },
      );
      
      final authResponse = AuthResponseModel.fromJson(response.data);
      return authResponse.user!;
      */

      throw Exception('API SignUp not yet implemented. Using Firebase instead.');
    } catch (e) {
      rethrow;
    }
  }
}

