import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/kyc_status.dart';
import '../entities/liveness_result.dart';
import '../entities/verification_document.dart';

abstract class KYCRepository {
  Future<Either<Failure, KYCStatusEntity>> getKYCStatus();
  Future<Either<Failure, bool>> verifyBvnNin({
    required String bvn,
    String? nin,
  });
  Future<Either<Failure, LivenessResult>> processLivenessSelfie({
    required String imagePath,
  });
  Future<Either<Failure, VerificationDocument>> uploadGovernmentId({
    required DocumentType documentType,
    required String documentNumber,
    required String filePath,
    DateTime? expiryDate,
  });
  Future<Either<Failure, bool>> submitAddressVerification({
    required String street,
    required String city,
    required String state,
    required String utilityBillPath,
  });
}
