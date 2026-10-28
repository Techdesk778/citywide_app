import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../repositories/kyc_repository.dart';

class SubmitAddressParams extends Equatable {
  final String street;
  final String city;
  final String state;
  final String utilityBillPath;

  const SubmitAddressParams({
    required this.street,
    required this.city,
    required this.state,
    required this.utilityBillPath,
  });

  @override
  List<Object?> get props => [street, city, state, utilityBillPath];
}

class SubmitAddressVerification implements UseCase<bool, SubmitAddressParams> {
  final KYCRepository repository;

  SubmitAddressVerification(this.repository);

  @override
  Future<Either<Failure, bool>> call(SubmitAddressParams params) async {
    return await repository.submitAddressVerification(
      street: params.street,
      city: params.city,
      state: params.state,
      utilityBillPath: params.utilityBillPath,
    );
  }
}
