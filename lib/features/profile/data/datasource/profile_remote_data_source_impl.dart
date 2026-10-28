import 'profile_remote_data_source.dart';
import '../models/kyc_status_model.dart';
import '../models/user_profile_model.dart';
import '../../domain/entities/kyc_status.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  @override
  Future<UserProfileModel> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return UserProfileModel(
      userId: 'user_123',
      phoneNumber: '+2348012345678',
      address: '123 City Street, Lagos',
      dateOfBirth: DateTime(1990, 1, 1),
      gender: 'Male',
      occupation: 'Software Engineer',
    );
  }

  @override
  Future<KYCStatusModel> getKYC() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const KYCStatusModel(
      level: KYCLevel.level1,
      isBvnVerified: true,
      isIdVerified: false,
      isAddressVerified: false,
    );
  }

  @override
  Future<KYCStatusModel> uploadKYC(String type, String path) async {
    await Future.delayed(const Duration(seconds: 1));
    return const KYCStatusModel(
      level: KYCLevel.level1,
      isBvnVerified: true,
      isIdVerified: true, // Now ID is verified after upload
      isAddressVerified: false,
    );
  }
}
