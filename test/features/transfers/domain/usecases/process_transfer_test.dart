import 'package:citywide_dev/features/transfers/domain/entities/beneficiary.dart';
import 'package:citywide_dev/features/transfers/domain/entities/transfer_request.dart';
import 'package:citywide_dev/features/transfers/domain/entities/transfer_result.dart';
import 'package:citywide_dev/features/transfers/domain/repositories/transfer_repository.dart';
import 'package:citywide_dev/features/transfers/domain/usecases/process_transfer.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTransferRepository extends Mock implements TransferRepository {}

void main() {
  late ProcessTransfer useCase;
  late MockTransferRepository mockRepository;

  setUpAll(() {
    registerFallbackValue(const TransferRequest(
      beneficiary: Beneficiary(beneficiaryId: '', fullName: '', accountNumber: '', bankName: '', bankCode: ''),
      amount: 0,
    ));
  });

  setUp(() {
    mockRepository = MockTransferRepository();
    useCase = ProcessTransfer(mockRepository);
  });

  const tBeneficiary = Beneficiary(
    beneficiaryId: '1',
    fullName: 'John',
    accountNumber: '123',
    bankName: 'Bank',
    bankCode: '001',
  );

  const tRequest = TransferRequest(
    beneficiary: tBeneficiary,
    amount: 100.0,
    remark: 'Test',
  );

  final tResult = TransferResult(
    transactionId: 'txn_1',
    reference: 'ref_1',
    amount: 100.0,
    status: 'success',
    timestamp: DateTime.now(),
  );

  test('should call processTransfer on repository and return result', () async {
    // Arrange
    when(() => mockRepository.processTransfer(request: any(named: 'request')))
        .thenAnswer((_) async => Right(tResult));

    // Act
    final result = await useCase(tRequest);

    // Assert
    expect(result, Right(tResult));
    verify(() => mockRepository.processTransfer(request: tRequest)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
