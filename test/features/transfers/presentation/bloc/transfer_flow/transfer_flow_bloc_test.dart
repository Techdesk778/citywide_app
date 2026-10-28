import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/features/transfers/domain/entities/beneficiary.dart';
import 'package:citywide_dev/features/transfers/domain/entities/transfer_request.dart';
import 'package:citywide_dev/features/transfers/domain/entities/transfer_result.dart';
import 'package:citywide_dev/features/transfers/domain/usecases/process_transfer.dart';
import 'package:citywide_dev/features/transfers/presentation/bloc/transfer_flow/transfer_flow_bloc.dart';
import 'package:citywide_dev/features/transfers/presentation/bloc/transfer_flow/transfer_flow_event.dart';
import 'package:citywide_dev/features/transfers/presentation/bloc/transfer_flow/transfer_flow_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockProcessTransfer extends Mock implements ProcessTransfer {}

void main() {
  late TransferFlowBloc bloc;
  late MockProcessTransfer mockProcessTransfer;

  setUpAll(() {
    registerFallbackValue(const TransferRequest(
      beneficiary: Beneficiary(beneficiaryId: '', fullName: '', accountNumber: '', bankName: '', bankCode: ''),
      amount: 0,
    ));
  });

  setUp(() {
    mockProcessTransfer = MockProcessTransfer();
    bloc = TransferFlowBloc(processTransfer: mockProcessTransfer);
  });

  tearDown(() {
    bloc.close();
  });

  const tBeneficiary = Beneficiary(
    beneficiaryId: '1',
    fullName: 'John',
    accountNumber: '123',
    bankName: 'Bank',
    bankCode: '001',
  );

  final tResult = TransferResult(
    transactionId: 'txn_1',
    reference: 'ref_1',
    amount: 100.0,
    status: 'success',
    timestamp: DateTime.now(),
  );

  test('initial state should be initial', () {
    expect(bloc.state, const TransferFlowState());
  });

  group('SelectBeneficiaryEvent', () {
    blocTest<TransferFlowBloc, TransferFlowState>(
      'should emit [selectingAmount] with beneficiary set',
      build: () => bloc,
      act: (bloc) => bloc.add(const SelectBeneficiaryEvent(tBeneficiary)),
      expect: () => [
        const TransferFlowState(
          status: TransferStatus.selectingAmount,
          beneficiary: tBeneficiary,
        ),
      ],
    );
  });

  group('ConfirmTransferEvent', () {
    blocTest<TransferFlowBloc, TransferFlowState>(
      'should emit [loading, success] with result when transfer is successful',
      build: () {
        when(() => mockProcessTransfer(any())).thenAnswer((_) async => Right(tResult));
        return bloc;
      },
      seed: () => const TransferFlowState(
        status: TransferStatus.confirming,
        beneficiary: tBeneficiary,
        amount: 100.0,
      ),
      act: (bloc) => bloc.add(const ConfirmTransferEvent('1234')),
      expect: () => [
        const TransferFlowState(
          status: TransferStatus.loading,
          beneficiary: tBeneficiary,
          amount: 100.0,
        ),
        TransferFlowState(
          status: TransferStatus.success,
          beneficiary: tBeneficiary,
          amount: 100.0,
          transferResult: tResult,
        ),
      ],
    );
  });
}
