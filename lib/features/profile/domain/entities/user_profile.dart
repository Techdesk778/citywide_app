import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String userId;
  final String phoneNumber;
  final String address;
  final DateTime dateOfBirth;
  final String gender;
  final String occupation;

  const UserProfile({
    required this.userId,
    required this.phoneNumber,
    required this.address,
    required this.dateOfBirth,
    required this.gender,
    required this.occupation,
  });

  @override
  List<Object?> get props => [userId, phoneNumber, address, dateOfBirth, gender, occupation];
}
