import '../models/kyc_status_model.dart';
import '../models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> getProfile();
  Future<KYCStatusModel> uploadKYC(String type, String path);
  Future<KYCStatusModel> getKYC();
}
