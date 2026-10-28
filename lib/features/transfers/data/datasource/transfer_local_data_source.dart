import '../models/beneficiary_model.dart';

abstract class TransferLocalDataSource {
  Future<void> cacheBeneficiaries(List<BeneficiaryModel> beneficiaries);
  Future<List<BeneficiaryModel>> getCachedBeneficiaries();
}
