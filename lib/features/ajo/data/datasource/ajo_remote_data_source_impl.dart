import 'package:citywide_dev/core/network/dio_client.dart';
import '../models/ajo_group_model.dart';
import '../models/cooperative_member_ledger_model.dart';
import '../models/thrift_payout_model.dart';
import '../../domain/entities/ajo_group.dart';
import 'ajo_remote_data_source.dart';

class AjoRemoteDataSourceImpl implements AjoRemoteDataSource {
  final DioClient dioClient;

  AjoRemoteDataSourceImpl({required this.dioClient});

  final List<AjoGroupModel> _groups = [
    AjoGroupModel(
      id: 'grp_thrift_001',
      name: 'SafeNigeria Thrift Pool',
      type: AjoType.thrift,
      frequency: ContributionFrequency.weekly,
      autoDebitDay: 'Friday',
      amountPerMember: 5000.0,
      adminUserId: 'usr_admin',
      adminName: 'Ayokunmi',
      totalPoolBalance: 50000.0,
      totalMembersCount: 10,
      isCacRegistered: false,
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
    AjoGroupModel(
      id: 'grp_coop_002',
      name: 'Lagos Traders Cooperative Society',
      type: AjoType.cooperative,
      frequency: ContributionFrequency.monthly,
      autoDebitDay: '20th',
      amountPerMember: 0.0,
      adminUserId: 'usr_admin',
      adminName: 'President Okon',
      totalPoolBalance: 2500000.0,
      totalMembersCount: 25,
      isCacRegistered: true,
      cacCertificateUrl: 'https://cac.gov.ng/cert/12345.pdf',
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
    ),
  ];

  @override
  Future<List<AjoGroupModel>> getUserAjoGroups(String userId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _groups;
  }

  @override
  Future<AjoGroupModel> createThriftGroup({
    required String name,
    required ContributionFrequency frequency,
    required String autoDebitDay,
    required double fixedAmount,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final newGroup = AjoGroupModel(
      id: 'grp_thrift_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      type: AjoType.thrift,
      frequency: frequency,
      autoDebitDay: autoDebitDay,
      amountPerMember: fixedAmount,
      adminUserId: adminUserId,
      adminName: adminName,
      totalPoolBalance: fixedAmount * (invitedPhoneNumbers.length + 1),
      totalMembersCount: invitedPhoneNumbers.length + 1,
      isCacRegistered: false,
      createdAt: DateTime.now(),
    );
    _groups.add(newGroup);
    return newGroup;
  }

  @override
  Future<AjoGroupModel> createCooperativeGroup({
    required String name,
    required bool isCacRegistered,
    String? cacCertificateUrl,
    required ContributionFrequency frequency,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final newGroup = AjoGroupModel(
      id: 'grp_coop_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      type: AjoType.cooperative,
      frequency: frequency,
      autoDebitDay: '20th',
      amountPerMember: 0.0,
      adminUserId: adminUserId,
      adminName: adminName,
      totalPoolBalance: 0.0,
      totalMembersCount: invitedPhoneNumbers.length + 1,
      isCacRegistered: isCacRegistered,
      cacCertificateUrl: cacCertificateUrl,
      createdAt: DateTime.now(),
    );
    _groups.add(newGroup);
    return newGroup;
  }

  @override
  Future<bool> joinAjoGroup({
    required String groupId,
    required String userId,
    required bool acceptAutoDebit,
    double? customContributionAmount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  @override
  Future<List<ThriftMemberModel>> getThriftMembers(String groupId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      ThriftMemberModel(
        userId: 'usr_001',
        name: 'Peter Okon',
        phoneNumber: '08101165193',
        payoutPosition: 1,
        payoutUniqueId: 'PAYOUT_ID_001',
        payoutDate: DateTime.now().add(const Duration(days: 1)),
        starRating: 5.0,
        isDefaulter: false,
        missedPaymentsCount: 0,
        hasCollectedPayout: false,
      ),
      ThriftMemberModel(
        userId: 'usr_002',
        name: 'Ayokunmi Silva',
        phoneNumber: '08023456789',
        payoutPosition: 2,
        payoutUniqueId: 'PAYOUT_ID_002',
        payoutDate: DateTime.now().add(const Duration(days: 8)),
        starRating: 4.8,
        isDefaulter: false,
        missedPaymentsCount: 0,
        hasCollectedPayout: false,
      ),
      ThriftMemberModel(
        userId: 'usr_003',
        name: 'Samson Ade',
        phoneNumber: '09012345678',
        payoutPosition: 3,
        payoutUniqueId: 'PAYOUT_ID_003',
        payoutDate: DateTime.now().add(const Duration(days: 15)),
        starRating: 2.5,
        isDefaulter: true,
        missedPaymentsCount: 2,
        hasCollectedPayout: false,
      ),
    ];
  }

  @override
  Future<List<CooperativeMemberModel>> getCooperativeMembers(String groupId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const [
      CooperativeMemberModel(
        userId: 'usr_001',
        name: 'Peter Okon',
        phoneNumber: '08101165193',
        position: 'President',
        customContributionAmount: 20000.0,
        ledgerBalance: 120000.0,
        approvedLoanLimit: 500000.0,
        claimedDividends: 35000.0,
        autoDebitEnabled: true,
      ),
      CooperativeMemberModel(
        userId: 'usr_002',
        name: 'Ayokunmi Silva',
        phoneNumber: '08023456789',
        position: 'Treasurer',
        customContributionAmount: 15000.0,
        ledgerBalance: 90000.0,
        approvedLoanLimit: 300000.0,
        claimedDividends: 20000.0,
        autoDebitEnabled: true,
      ),
    ];
  }

  @override
  Future<bool> requestCooperativeWithdrawal({
    required String groupId,
    required String userId,
    required double amount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }

  @override
  Future<bool> fundCooperativeLedger({
    required String groupId,
    required String userId,
    required double amount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }

  @override
  Future<bool> reportFraudAlert({
    required String groupId,
    required String reporterUserId,
    required String suspectUserId,
    required String reason,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }
}
