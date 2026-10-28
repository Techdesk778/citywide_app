import 'package:citywide_dev/features/profile/data/models/user_profile_model.dart';
import 'package:citywide_dev/features/profile/domain/entities/user_profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tDate = DateTime(1990, 1, 1);
  final tUserProfileModel = UserProfileModel(
    userId: 'user_123',
    phoneNumber: '+2348012345678',
    address: '123 Street',
    dateOfBirth: tDate,
    gender: 'Male',
    occupation: 'Engineer',
  );

  group('UserProfileModel', () {
    test('should be a subclass of UserProfile entity', () {
      expect(tUserProfileModel, isA<UserProfile>());
    });

    test('fromJson should return a valid model', () {
      final Map<String, dynamic> jsonMap = {
        'userId': 'user_123',
        'phone_number': '+2348012345678',
        'address': '123 Street',
        'date_of_birth': tDate.toIso8601String(),
        'gender': 'Male',
        'occupation': 'Engineer',
      };

      final result = UserProfileModel.fromJson(jsonMap);

      expect(result, tUserProfileModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tUserProfileModel.toJson();

      final expectedMap = {
        'userId': 'user_123',
        'phone_number': '+2348012345678',
        'address': '123 Street',
        'date_of_birth': tDate.toIso8601String(),
        'gender': 'Male',
        'occupation': 'Engineer',
      };

      expect(result, expectedMap);
    });
  });
}
