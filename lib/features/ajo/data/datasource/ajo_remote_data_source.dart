import '../models/ajo_group_model.dart';
import '../models/cooperative_member_ledger_model.dart';
import '../models/thrift_payout_model.dart';
import '../../domain/entities/ajo_group.dart';

abstract class AjoRemoteDataSource {
  Future<List<AjoGroupModel>> getUserAjoGroups(String userId);
  Future<AjoGroupModel> createThriftGroup({
    required String name,
    required ContributionFrequency frequency,
    required String autoDebitDay,
    required double fixedAmount,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  });
  Future<AjoGroupModel> createCooperativeGroup({
    required String name,
    required bool isCacRegistered,
    String? cacCertificateUrl,
    required ContributionFrequency frequency,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  });
  Future<bool> joinAjoGroup({
    required String groupId,
    required String userId,
    required bool acceptAutoDebit,
    double? customContributionAmount,
  });
  Future<List<ThriftMemberModel>> getThriftMembers(String groupId);
  Future<List<CooperativeMemberModel>> getCooperativeMembers(String groupId);
  Future<bool> requestCooperativeWithdrawal({
    required String groupId,
    required String userId,
    required double amount,
  });
  Future<bool> fundCooperativeLedger({
    required String groupId,
    required String userId,
    required double amount,
  });
  Future<bool> reportFraudAlert({
    required String groupId,
    required String reporterUserId,
    required String suspectUserId,
    required String reason,
  });
}
