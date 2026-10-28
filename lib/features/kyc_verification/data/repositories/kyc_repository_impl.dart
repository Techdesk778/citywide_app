import 'package:citywide_dev/core/exceptions/exception.dart';
import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/kyc_status.dart';
import '../../domain/entities/liveness_result.dart';
import '../../domain/entities/verification_document.dart';
import '../../domain/repositories/kyc_repository.dart';
import '../datasources/kyc_local_data_source.dart';
import '../datasources/kyc_remote_data_source.dart';

class KYCRepositoryImpl implements KYCRepository {
  final KYCRemoteDataSource remoteDataSource;
  final KYCLocalDataSource localDataSource;

  KYCRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, KYCStatusEntity>> getKYCStatus() async {
    try {
      final cached = await localDataSource.getCachedKYCStatus();
      final remoteStatus = await remoteDataSource.getKYCStatus();

      if (cached != null && (cached.isBvnVerified || cached.tier != KYCTier.unverified)) {
        if (!remoteStatus.isBvnVerified && remoteStatus.tier == KYCTier.unverified) {
          remoteDataSource.updateStatus(cached);
          return Right(cached);
        }
      }

      await localDataSource.cacheKYCStatus(remoteStatus);
      return Right(remoteStatus);
    } on ServerException catch (e) {
      final cached = await localDataSource.getCachedKYCStatus();
      if (cached != null) return Right(cached);
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      final cached = await localDataSource.getCachedKYCStatus();
      if (cached != null) return Right(cached);
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyBvnNin({
    required String bvn,
    String? nin,
  }) async {
    try {
      final result = await remoteDataSource.verifyBvnNin(bvn: bvn, nin: nin);
      final updatedStatus = await remoteDataSource.getKYCStatus();
      await localDataSource.cacheKYCStatus(updatedStatus);
      return Right(result.isVerified);
    } catch (e) {
      return Left(ServerFailure('BVN/NIN verification failed: $e'));
    }
  }

  @override
  Future<Either<Failure, LivenessResult>> processLivenessSelfie({
    required String imagePath,
  }) async {
    try {
      final res = await remoteDataSource.processLivenessSelfie(imagePath: imagePath);
      final updatedStatus = await remoteDataSource.getKYCStatus();
      await localDataSource.cacheKYCStatus(updatedStatus);
      return Right(LivenessResult(
        isPassed: res['is_passed'] as bool? ?? false,
        confidenceScore: (res['confidence_score'] as num?)?.toDouble() ?? 0.0,
        imagePath: imagePath,
        sessionId: res['session_id'] as String?,
      ));
    } catch (e) {
      return Left(ServerFailure('Liveness check failed: $e'));
    }
  }

  @override
  Future<Either<Failure, VerificationDocument>> uploadGovernmentId({
    required DocumentType documentType,
    required String documentNumber,
    required String filePath,
    DateTime? expiryDate,
  }) async {
    try {
      final docModel = await remoteDataSource.uploadGovernmentId(
        documentType: documentType,
        documentNumber: documentNumber,
        filePath: filePath,
        expiryDate: expiryDate,
      );
      final updatedStatus = await remoteDataSource.getKYCStatus();
      await localDataSource.cacheKYCStatus(updatedStatus);
      return Right(docModel);
    } catch (e) {
      return Left(ServerFailure('Document upload failed: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> submitAddressVerification({
    required String street,
    required String city,
    required String state,
    required String utilityBillPath,
  }) async {
    try {
      final result = await remoteDataSource.submitAddressVerification(
        street: street,
        city: city,
        state: state,
        utilityBillPath: utilityBillPath,
      );
      final updatedStatus = await remoteDataSource.getKYCStatus();
      await localDataSource.cacheKYCStatus(updatedStatus);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure('Address verification failed: $e'));
    }
  }
}
