import 'package:citywide_dev/core/network/dio_client.dart';
import 'package:citywide_dev/features/escrow/data/datasources/escrow_remote_data_source_impl.dart';
import 'package:citywide_dev/features/escrow/data/repositories/escrow_repository_impl.dart';
import 'package:citywide_dev/features/escrow/domain/usecases/confirm_escrow_delivery.dart';
import 'package:citywide_dev/features/escrow/domain/usecases/file_escrow_dispute.dart';
import 'package:citywide_dev/features/escrow/domain/usecases/initiate_international_escrow.dart';
import 'package:citywide_dev/features/escrow/domain/usecases/initiate_local_escrow.dart';
import 'package:citywide_dev/features/escrow/presentation/bloc/escrow_bloc.dart';
import 'package:citywide_dev/features/escrow/presentation/bloc/escrow_event.dart';
import 'package:citywide_dev/features/escrow/presentation/bloc/escrow_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late EscrowBloc bloc;
  late EscrowRepositoryImpl repository;

  setUp(() {
    final dioClient = DioClient(Dio());
    final dataSource = EscrowRemoteDataSourceImpl(dioClient: dioClient);
    repository = EscrowRepositoryImpl(remoteDataSource: dataSource);

    bloc = EscrowBloc(
      repository: repository,
      initiateLocalEscrow: InitiateLocalEscrow(repository),
      initiateInternationalEscrow: InitiateInternationalEscrow(repository),
      confirmEscrowDelivery: ConfirmEscrowDelivery(repository),
      fileEscrowDispute: FileEscrowDispute(repository),
    );
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be EscrowStatusEnum.initial', () {
    expect(bloc.state.status, equals(EscrowStatusEnum.initial));
  });

  test('FetchActiveEscrowsEvent emits loaded with active escrows', () async {
    bloc.add(const FetchActiveEscrowsEvent('usr_123'));

    await expectLater(
      bloc.stream,
      emitsInOrder([
        const EscrowState(status: EscrowStatusEnum.loading),
        predicate<EscrowState>((s) => s.status == EscrowStatusEnum.loaded && s.activeEscrows.isNotEmpty),
      ]),
    );
  });
}
