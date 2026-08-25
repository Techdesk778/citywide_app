import 'package:citywide_dev/features/auth/domain/entities/app_user.dart';

class UserModel extends UserEntity{
  const UserModel({
    required super.id,
    required super.surname,
    required super.firstName,
    required super.email,
});

  factory UserModel.fromJson(Map<String, dynamic>json) {
    return UserModel(
        id: json['id'] as String? ??'',
        surname: json['surname'] as String? ?? '',
        firstName: json['firstName'] as String? ?? '',
        email: json['email'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'id': id,
      'surname': surname,
      'firstName': firstName,
      'email': email,
    };
  }
}