import '../../domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.userId,
    required super.phoneNumber,
    required super.address,
    required super.dateOfBirth,
    required super.gender,
    required super.occupation,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      userId: json['userId'] as String,
      phoneNumber: json['phone_number'] as String,
      address: json['address'] as String,
      dateOfBirth: DateTime.parse(json['date_of_birth'] as String),
      gender: json['gender'] as String,
      occupation: json['occupation'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'phone_number': phoneNumber,
      'address': address,
      'date_of_birth': dateOfBirth.toIso8601String(),
      'gender': gender,
      'occupation': occupation,
    };
  }
}
