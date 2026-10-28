import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../entities/beneficiary.dart';
import '../entities/transfer_fee_quote.dart';
import '../entities/transfer_request.dart';

import '../entities/transfer_result.dart';

abstract class TransferRepository {
  Future<Either<Failure, Beneficiary>> validateAccountNumber({
    required String accountNumber,
    required String bankCode,
  });

  Future<Either<Failure, TransferFeeQuote>> getTransferFee({
    required double amount,
    required String currency,
  });

  Future<Either<Failure, TransferResult>> processTransfer({
    required TransferRequest request,
  });

  Future<Either<Failure, List<Beneficiary>>> getSavedBeneficiaries();
}
