import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/ajo_repository.dart';

class RequestCooperativeWithdrawalParams extends Equatable {
  final String groupId;
  final String userId;
  final double amount;

  const RequestCooperativeWithdrawalParams({
    required this.groupId,
    required this.userId,
    required this.amount,
  });

  @override
  List<Object?> get props => [groupId, userId, amount];
}

class RequestCooperativeWithdrawal implements UseCase<bool, RequestCooperativeWithdrawalParams> {
  final AjoRepository repository;

  RequestCooperativeWithdrawal(this.repository);

  @override
  Future<Either<Failure, bool>> call(RequestCooperativeWithdrawalParams params) async {
    return await repository.requestCooperativeWithdrawal(
      groupId: params.groupId,
      userId: params.userId,
      amount: params.amount,
    );
  }
}
