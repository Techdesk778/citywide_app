import 'package:citywide_dev/core/network/dio_client.dart';
import 'package:citywide_dev/features/ajo/data/datasource/ajo_remote_data_source_impl.dart';
import 'package:citywide_dev/features/ajo/data/repositories/ajo_repository_impl.dart';
import 'package:citywide_dev/features/ajo/domain/usecases/create_cooperative_group.dart';
import 'package:citywide_dev/features/ajo/domain/usecases/create_thrift_group.dart';
import 'package:citywide_dev/features/ajo/domain/usecases/report_fraud_alert.dart';
import 'package:citywide_dev/features/ajo/domain/usecases/request_cooperative_withdrawal.dart';
import 'package:citywide_dev/features/ajo/presentation/bloc/ajo_bloc.dart';
import 'package:citywide_dev/features/ajo/presentation/bloc/ajo_event.dart';
import 'package:citywide_dev/features/ajo/presentation/bloc/ajo_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AjoBloc bloc;
  late AjoRepositoryImpl repository;

  setUp(() {
    final dioClient = DioClient(Dio());
    final dataSource = AjoRemoteDataSourceImpl(dioClient: dioClient);
    repository = AjoRepositoryImpl(remoteDataSource: dataSource);

    bloc = AjoBloc(
      repository: repository,
      createThriftGroup: CreateThriftGroup(repository),
      createCooperativeGroup: CreateCooperativeGroup(repository),
      requestCooperativeWithdrawal: RequestCooperativeWithdrawal(repository),
      reportFraudAlert: ReportFraudAlert(repository),
    );
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be AjoStatus.initial', () {
    expect(bloc.state.status, equals(AjoStatus.initial));
  });

  test('FetchUserAjoGroupsEvent emits loaded with groups', () async {
    bloc.add(const FetchUserAjoGroupsEvent('usr_123'));

    await expectLater(
      bloc.stream,
      emitsInOrder([
        const AjoState(status: AjoStatus.loading),
        predicate<AjoState>((s) => s.status == AjoStatus.loaded && s.userGroups.isNotEmpty),
      ]),
    );
  });
}
