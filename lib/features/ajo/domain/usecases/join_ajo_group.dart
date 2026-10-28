import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/ajo_repository.dart';

class JoinAjoParams extends Equatable {
  final String groupId;
  final String userId;
  final bool acceptAutoDebit;
  final double? customContributionAmount;

  const JoinAjoParams({
    required this.groupId,
    required this.userId,
    required this.acceptAutoDebit,
    this.customContributionAmount,
  });

  @override
  List<Object?> get props => [groupId, userId, acceptAutoDebit, customContributionAmount];
}

class JoinAjoGroup implements UseCase<bool, JoinAjoParams> {
  final AjoRepository repository;

  JoinAjoGroup(this.repository);

  @override
  Future<Either<Failure, bool>> call(JoinAjoParams params) async {
    return await repository.joinAjoGroup(
      groupId: params.groupId,
      userId: params.userId,
      acceptAutoDebit: params.acceptAutoDebit,
      customContributionAmount: params.customContributionAmount,
    );
  }
}
