import 'package:citywide_dev/features/auth/data/models/user_model.dart';
import 'package:citywide_dev/features/auth/domain/entities/app_user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const tUserModel = UserModel(
    userId: '1',
    surname: 'Doe',
    firstName: 'John',
    email: 'john.doe@example.com',
    phoneNumber: null,
    profileImage: null,
  );

  group('UserModel', () {
    test('should be a subclass of UserEntity entity', () {
      expect(tUserModel, isA<UserEntity>());
    });

    test('fromJson should return a valid model', () {
      final Map<String, dynamic> jsonMap = {
        'id': '1',
        'surname': 'Doe',
        'firstName': 'John',
        'email': 'john.doe@example.com',
        'phoneNumber': null,
        'profileImage': null,
      };

      final result = UserModel.fromJson(jsonMap);

      expect(result, tUserModel);
    });

    test('toJson should return a JSON map containing the proper data', () {
      final result = tUserModel.toJson();

      final expectedMap = {
        'userId': '1',
        'surname': 'Doe',
        'firstName': 'John',
        'email': 'john.doe@example.com',
        'phoneNumber': null,
        'profileImage': null,
      };

      expect(result, expectedMap);
    });
  });
}
