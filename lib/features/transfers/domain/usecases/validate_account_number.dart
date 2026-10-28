import 'package:dartz/dartz.dart';
import '../../../../core/failures/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/beneficiary.dart';
import '../repositories/transfer_repository.dart';

class ValidateAccountNumber implements UseCase<Beneficiary, ValidateAccountParams> {
  final TransferRepository repository;

  ValidateAccountNumber(this.repository);

  @override
  Future<Either<Failure, Beneficiary>> call(ValidateAccountParams params) async {
    return await repository.validateAccountNumber(
      accountNumber: params.accountNumber,
      bankCode: params.bankCode,
    );
  }
}

class ValidateAccountParams {
  final String accountNumber;
  final String bankCode;

  const ValidateAccountParams({required this.accountNumber, required this.bankCode});
}
