import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../entities/kyc_status.dart';
import '../entities/user_profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, UserProfile>> getUserProfile();
  Future<Either<Failure, void>> updateBiometricSettings(bool enabled);
  Future<Either<Failure, KYCStatus>> submitKYCDocument({
    required String documentType,
    required String documentPath,
  });
  Future<Either<Failure, KYCStatus>> getKYCStatus();
}
