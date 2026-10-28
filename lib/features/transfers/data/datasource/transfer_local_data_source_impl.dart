import 'transfer_local_data_source.dart';
import '../models/beneficiary_model.dart';

class TransferLocalDataSourceImpl implements TransferLocalDataSource {
  List<BeneficiaryModel> _cache = [];

  @override
  Future<void> cacheBeneficiaries(List<BeneficiaryModel> beneficiaries) async {
    _cache = beneficiaries;
  }

  @override
  Future<List<BeneficiaryModel>> getCachedBeneficiaries() async {
    return _cache;
  }
}
