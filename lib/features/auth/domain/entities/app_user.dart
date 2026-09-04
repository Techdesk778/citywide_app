import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String surname;
  final String firstName;
  final String email;
  final String? profileImage;

  const UserEntity({
    required this.id,
    required this.surname,
    required this.firstName,
    required this.email,
    this.profileImage,
  });

  // Added factory constructor
  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as String,
      surname: json['surname'] as String,
      firstName: json['firstName'] as String,
      email: json['email'] as String,
      profileImage: json['profileImage'] as String?,
    );
  }

  // Added toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'surname': surname,
      'firstName': firstName,
      'email': email,
      'profileImage': profileImage,
    };
  }

  String get fullName => '$firstName $surname';

  @override
  List<Object?> get props => [id, surname, firstName, email, profileImage];
}