import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/card_entity.dart';
import '../repositories/card_repository.dart';

class GetCardsUseCase implements UseCase<List<CardEntity>, NoParams> {
  final CardRepository repository;

  GetCardsUseCase(this.repository);

  @override
  Future<Either<Failure, List<CardEntity>>> call(NoParams params) async {
    final result = await repository.getCards();
    return result.fold(
      (error) => Left(ServerFailure(error)),
      (cards) => Right(cards),
    );
  }
}
