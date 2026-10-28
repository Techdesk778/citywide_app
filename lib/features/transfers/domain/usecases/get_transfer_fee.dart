import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/transfer_fee_quote.dart';
import '../repositories/transfer_repository.dart';

class GetTransferFee implements UseCase<TransferFeeQuote, GetTransferFeeParams> {
  final TransferRepository repository;

  GetTransferFee(this.repository);

  @override
  Future<Either<Failure, TransferFeeQuote>> call(GetTransferFeeParams params) async {
    return await repository.getTransferFee(
      amount: params.amount,
      currency: params.currency,
    );
  }
}

class GetTransferFeeParams {
  final double amount;
  final String currency;

  const GetTransferFeeParams({required this.amount, required this.currency});
}
