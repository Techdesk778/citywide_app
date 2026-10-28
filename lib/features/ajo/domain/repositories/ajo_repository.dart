import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../entities/ajo_group.dart';
import '../entities/cooperative_member.dart';
import '../entities/thrift_member.dart';

abstract class AjoRepository {
  Future<Either<Failure, List<AjoGroupEntity>>> getUserAjoGroups(String userId);
  Future<Either<Failure, AjoGroupEntity>> createThriftGroup({
    required String name,
    required ContributionFrequency frequency,
    required String autoDebitDay,
    required double fixedAmount,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  });
  Future<Either<Failure, AjoGroupEntity>> createCooperativeGroup({
    required String name,
    required bool isCacRegistered,
    String? cacCertificateUrl,
    required ContributionFrequency frequency,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  });
  Future<Either<Failure, bool>> joinAjoGroup({
    required String groupId,
    required String userId,
    required bool acceptAutoDebit,
    double? customContributionAmount,
  });
  Future<Either<Failure, List<ThriftMemberEntity>>> getThriftMembers(String groupId);
  Future<Either<Failure, List<CooperativeMemberEntity>>> getCooperativeMembers(String groupId);
  Future<Either<Failure, bool>> requestCooperativeWithdrawal({
    required String groupId,
    required String userId,
    required double amount,
  });
  Future<Either<Failure, bool>> fundCooperativeLedger({
    required String groupId,
    required String userId,
    required double amount,
  });
  Future<Either<Failure, bool>> reportFraudAlert({
    required String groupId,
    required String reporterUserId,
    required String suspectUserId,
    required String reason,
  });
}
