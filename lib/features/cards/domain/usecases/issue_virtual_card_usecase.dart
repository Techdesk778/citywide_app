import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/virtual_card.dart';
import '../repositories/card_repository.dart';

class IssueVirtualCardUseCase implements UseCase<VirtualCard, IssueVirtualCardParams> {
  final CardRepository repository;

  IssueVirtualCardUseCase(this.repository);

  @override
  Future<Either<Failure, VirtualCard>> call(IssueVirtualCardParams params) async {
    final result = await repository.issueVirtualCard(
      spendingLimit: params.spendingLimit,
      currency: params.currency,
    );
    return result.fold(
      (error) => Left(ServerFailure(error)),
      (card) => Right(card),
    );
  }
}

class IssueVirtualCardParams {
  final double spendingLimit;
  final String currency;

  const IssueVirtualCardParams({
    required this.spendingLimit,
    required this.currency,
  });
}
