import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String userId;
  final String surname;
  final String firstName;
  final String email;
  final String? phoneNumber;
  final String? profileImage;

  const UserEntity({
    required this.userId,
    required this.surname,
    required this.firstName,
    required this.email,
    this.phoneNumber,
    this.profileImage,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      userId: json['userId'] as String? ?? json['id'] as String? ?? '',
      surname: json['surname'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String? ?? json['phone'] as String?,
      profileImage: json['profileImage'] as String?,
    );
  }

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

  String get fullName => '$firstName $surname';

  String get walletId {
    if (phoneNumber != null && phoneNumber!.isNotEmpty) {
      final clean = phoneNumber!.replaceAll(RegExp(r'\D'), '');
      if (clean.length == 11 && clean.startsWith('0')) {
        return clean.substring(1);
      }
      return clean;
    }
    return '8101165193';
  }

  @override
  List<Object?> get props => [userId, surname, firstName, email, phoneNumber, profileImage];
}
