import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/card_repository.dart';

class FreezeCardUseCase implements UseCase<void, FreezeCardParams> {
  final CardRepository repository;

  FreezeCardUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(FreezeCardParams params) async {
    final result = await repository.toggleFreezeCard(params.cardId, params.freeze);
    return result.fold(
      (error) => Left(ServerFailure(error)),
      (_) => const Right(null),
    );
  }
}

class FreezeCardParams {
  final String cardId;
  final bool freeze;

  const FreezeCardParams({required this.cardId, required this.freeze});
}
