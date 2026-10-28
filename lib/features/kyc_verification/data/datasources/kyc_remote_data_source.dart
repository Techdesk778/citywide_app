import 'package:citywide_dev/core/network/dio_client.dart';
import '../models/bvn_nin_verification_model.dart';
import '../models/document_upload_model.dart';
import '../models/kyc_status_model.dart';
import '../../domain/entities/verification_document.dart';
import '../../domain/entities/kyc_status.dart';

abstract class KYCRemoteDataSource {
  Future<KYCStatusModel> getKYCStatus();
  void updateStatus(KYCStatusModel status);
  Future<BvnNinVerificationModel> verifyBvnNin({
    required String bvn,
    String? nin,
  });
  Future<Map<String, dynamic>> processLivenessSelfie({
    required String imagePath,
  });
  Future<DocumentUploadModel> uploadGovernmentId({
    required DocumentType documentType,
    required String documentNumber,
    required String filePath,
    DateTime? expiryDate,
  });
  Future<bool> submitAddressVerification({
    required String street,
    required String city,
    required String state,
    required String utilityBillPath,
  });
}

class KYCRemoteDataSourceImpl implements KYCRemoteDataSource {
  final DioClient dioClient;

  KYCStatusModel _currentStatus = const KYCStatusModel(
    tier: KYCTier.unverified,
    isBvnVerified: false,
    isNinVerified: false,
    isLivenessVerified: false,
    isIdVerified: false,
    isAddressVerified: false,
    dailyLimit: 50000.0,
    singleTransactionLimit: 50000.0,
  );

  KYCRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<KYCStatusModel> getKYCStatus() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _currentStatus;
  }

  @override
  void updateStatus(KYCStatusModel status) {
    _currentStatus = status;
  }

  @override
  Future<BvnNinVerificationModel> verifyBvnNin({
    required String bvn,
    String? nin,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _currentStatus = KYCStatusModel(
      tier: KYCTier.tier1,
      isBvnVerified: true,
      isNinVerified: nin != null && nin.isNotEmpty,
      isLivenessVerified: _currentStatus.isLivenessVerified,
      isIdVerified: _currentStatus.isIdVerified,
      isAddressVerified: _currentStatus.isAddressVerified,
      dailyLimit: 300000.0,
      singleTransactionLimit: 100000.0,
    );

    return const BvnNinVerificationModel(
      isVerified: true,
      firstName: 'John',
      lastName: 'Doe',
      phoneNumber: '08012345678',
      message: 'BVN/NIN verified successfully. Tier 1 unlocked!',
    );
  }

  @override
  Future<Map<String, dynamic>> processLivenessSelfie({
    required String imagePath,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    _currentStatus = KYCStatusModel(
      tier: _currentStatus.tier == KYCTier.tier3 ? KYCTier.tier3 : KYCTier.tier2,
      isBvnVerified: _currentStatus.isBvnVerified,
      isNinVerified: _currentStatus.isNinVerified,
      isLivenessVerified: true,
      isIdVerified: _currentStatus.isIdVerified,
      isAddressVerified: _currentStatus.isAddressVerified,
      dailyLimit: 500000.0,
      singleTransactionLimit: 250000.0,
    );

    return {
      'is_passed': true,
      'confidence_score': 0.98,
      'session_id': 'liveness_sess_${DateTime.now().millisecondsSinceEpoch}',
    };
  }

  @override
  Future<DocumentUploadModel> uploadGovernmentId({
    required DocumentType documentType,
    required String documentNumber,
    required String filePath,
    DateTime? expiryDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1200));
    _currentStatus = KYCStatusModel(
      tier: _currentStatus.isAddressVerified ? KYCTier.tier3 : _currentStatus.tier,
      isBvnVerified: _currentStatus.isBvnVerified,
      isNinVerified: _currentStatus.isNinVerified,
      isLivenessVerified: _currentStatus.isLivenessVerified,
      isIdVerified: true,
      isAddressVerified: _currentStatus.isAddressVerified,
      dailyLimit: 1000000.0,
      singleTransactionLimit: 500000.0,
    );

    return DocumentUploadModel(
      id: 'doc_${DateTime.now().millisecondsSinceEpoch}',
      type: documentType,
      documentNumber: documentNumber,
      fileUrl: filePath,
      status: 'verified',
      expiryDate: expiryDate,
    );
  }

  @override
  Future<bool> submitAddressVerification({
    required String street,
    required String city,
    required String state,
    required String utilityBillPath,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _currentStatus = KYCStatusModel(
      tier: KYCTier.tier3,
      isBvnVerified: _currentStatus.isBvnVerified,
      isNinVerified: _currentStatus.isNinVerified,
      isLivenessVerified: _currentStatus.isLivenessVerified,
      isIdVerified: _currentStatus.isIdVerified,
      isAddressVerified: true,
      dailyLimit: 5000000.0,
      singleTransactionLimit: 2500000.0,
    );

    return true;
  }
}
