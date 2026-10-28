import 'package:equatable/equatable.dart';

class BvnNinVerificationModel extends Equatable {
  final bool isVerified;
  final String? firstName;
  final String? lastName;
  final String? dateOfBirth;
  final String? phoneNumber;
  final String? message;

  const BvnNinVerificationModel({
    required this.isVerified,
    this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.phoneNumber,
    this.message,
  });

  factory BvnNinVerificationModel.fromJson(Map<String, dynamic> json) {
    return BvnNinVerificationModel(
      isVerified: json['is_verified'] as bool? ?? false,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      phoneNumber: json['phone_number'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_verified': isVerified,
      'first_name': firstName,
      'last_name': lastName,
      'date_of_birth': dateOfBirth,
      'phone_number': phoneNumber,
      'message': message,
    };
  }

  @override
  List<Object?> get props => [isVerified, firstName, lastName, dateOfBirth, phoneNumber, message];
}
