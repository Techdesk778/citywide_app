import 'package:citywide_dev/core/failures/failure.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/ajo_group.dart';
import '../../domain/entities/cooperative_member.dart';
import '../../domain/entities/thrift_member.dart';
import '../../domain/repositories/ajo_repository.dart';
import '../datasource/ajo_remote_data_source.dart';

class AjoRepositoryImpl implements AjoRepository {
  final AjoRemoteDataSource remoteDataSource;

  AjoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<AjoGroupEntity>>> getUserAjoGroups(String userId) async {
    try {
      final groups = await remoteDataSource.getUserAjoGroups(userId);
      return Right(groups);
    } catch (e) {
      return Left(ServerFailure('Failed to fetch Ajo groups: $e'));
    }
  }

  @override
  Future<Either<Failure, AjoGroupEntity>> createThriftGroup({
    required String name,
    required ContributionFrequency frequency,
    required String autoDebitDay,
    required double fixedAmount,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  }) async {
    try {
      final group = await remoteDataSource.createThriftGroup(
        name: name,
        frequency: frequency,
        autoDebitDay: autoDebitDay,
        fixedAmount: fixedAmount,
        adminUserId: adminUserId,
        adminName: adminName,
        invitedPhoneNumbers: invitedPhoneNumbers,
      );
      return Right(group);
    } catch (e) {
      return Left(ServerFailure('Failed to create Thrift group: $e'));
    }
  }

  @override
  Future<Either<Failure, AjoGroupEntity>> createCooperativeGroup({
    required String name,
    required bool isCacRegistered,
    String? cacCertificateUrl,
    required ContributionFrequency frequency,
    required String adminUserId,
    required String adminName,
    required List<String> invitedPhoneNumbers,
  }) async {
    try {
      final group = await remoteDataSource.createCooperativeGroup(
        name: name,
        isCacRegistered: isCacRegistered,
        cacCertificateUrl: cacCertificateUrl,
        frequency: frequency,
        adminUserId: adminUserId,
        adminName: adminName,
        invitedPhoneNumbers: invitedPhoneNumbers,
      );
      return Right(group);
    } catch (e) {
      return Left(ServerFailure('Failed to create Cooperative group: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> joinAjoGroup({
    required String groupId,
    required String userId,
    required bool acceptAutoDebit,
    double? customContributionAmount,
  }) async {
    try {
      final res = await remoteDataSource.joinAjoGroup(
        groupId: groupId,
        userId: userId,
        acceptAutoDebit: acceptAutoDebit,
        customContributionAmount: customContributionAmount,
      );
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Failed to join Ajo group: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ThriftMemberEntity>>> getThriftMembers(String groupId) async {
    try {
      final members = await remoteDataSource.getThriftMembers(groupId);
      return Right(members);
    } catch (e) {
      return Left(ServerFailure('Failed to load Thrift members: $e'));
    }
  }

  @override
  Future<Either<Failure, List<CooperativeMemberEntity>>> getCooperativeMembers(String groupId) async {
    try {
      final members = await remoteDataSource.getCooperativeMembers(groupId);
      return Right(members);
    } catch (e) {
      return Left(ServerFailure('Failed to load Cooperative members: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> requestCooperativeWithdrawal({
    required String groupId,
    required String userId,
    required double amount,
  }) async {
    try {
      final res = await remoteDataSource.requestCooperativeWithdrawal(
        groupId: groupId,
        userId: userId,
        amount: amount,
      );
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Withdrawal request failed: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> fundCooperativeLedger({
    required String groupId,
    required String userId,
    required double amount,
  }) async {
    try {
      final res = await remoteDataSource.fundCooperativeLedger(
        groupId: groupId,
        userId: userId,
        amount: amount,
      );
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Ledger funding failed: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> reportFraudAlert({
    required String groupId,
    required String reporterUserId,
    required String suspectUserId,
    required String reason,
  }) async {
    try {
      final res = await remoteDataSource.reportFraudAlert(
        groupId: groupId,
        reporterUserId: reporterUserId,
        suspectUserId: suspectUserId,
        reason: reason,
      );
      return Right(res);
    } catch (e) {
      return Left(ServerFailure('Fraud report submission failed: $e'));
    }
  }
}
