import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/ajo_repository.dart';

class ReportFraudParams extends Equatable {
  final String groupId;
  final String reporterUserId;
  final String suspectUserId;
  final String reason;

  const ReportFraudParams({
    required this.groupId,
    required this.reporterUserId,
    required this.suspectUserId,
    required this.reason,
  });

  @override
  List<Object?> get props => [groupId, reporterUserId, suspectUserId, reason];
}

class ReportFraudAlert implements UseCase<bool, ReportFraudParams> {
  final AjoRepository repository;

  ReportFraudAlert(this.repository);

  @override
  Future<Either<Failure, bool>> call(ReportFraudParams params) async {
    return await repository.reportFraudAlert(
      groupId: params.groupId,
      reporterUserId: params.reporterUserId,
      suspectUserId: params.suspectUserId,
      reason: params.reason,
    );
  }
}
