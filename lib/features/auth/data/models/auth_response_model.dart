import 'user_model.dart';

class AuthResponseModel {
  final String status;
  final String message;
  final UserModel? user;
  final String? token;

  AuthResponseModel({
    required this.status,
    required this.message,
    this.user,
    this.token,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      status: json['status'] as String? ?? 'error',
      message: json['message'] as String? ?? '',
      user: json['user'] != null 
          ? UserModel.fromJson(json['user'] as Map<String, dynamic>) 
          : null,
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'user': user?.toJson(),
      'token': token,
    };
  }
}
