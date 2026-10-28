import 'package:citywide_dev/features/auth/domain/entities/app_user.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.userId,
    required super.surname,
    required super.firstName,
    required super.email,
    super.phoneNumber,
    super.profileImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'] as String? ?? json['id'] as String? ?? '',
      surname: json['surname'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String? ?? json['phone'] as String?,
      profileImage: json['profileImage'] as String?,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'surname': surname,
      'firstName': firstName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
    };
  }
}
