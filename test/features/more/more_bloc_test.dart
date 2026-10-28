import 'package:citywide_dev/core/network/dio_client.dart';
import 'package:citywide_dev/features/more/data/datasources/more_remote_data_source_impl.dart';
import 'package:citywide_dev/features/more/data/repositories/more_repository_impl.dart';
import 'package:citywide_dev/features/more/domain/usecases/get_more_features.dart';
import 'package:citywide_dev/features/more/presentation/bloc/more_bloc.dart';
import 'package:citywide_dev/features/more/presentation/bloc/more_event.dart';
import 'package:citywide_dev/features/more/presentation/bloc/more_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MoreBloc bloc;

  setUp(() {
    final dioClient = DioClient(Dio());
    final dataSource = MoreRemoteDataSourceImpl(dioClient: dioClient);
    final repository = MoreRepositoryImpl(remoteDataSource: dataSource);

    bloc = MoreBloc(
      getMoreFeatures: GetMoreFeatures(repository),
    );
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be MoreStatus.initial', () {
    expect(bloc.state.status, equals(MoreStatus.initial));
  });

  test('FetchMoreFeaturesEvent emits loaded features list', () async {
    bloc.add(FetchMoreFeaturesEvent());

    await expectLater(
      bloc.stream,
      emitsInOrder([
        const MoreState(status: MoreStatus.loading),
        predicate<MoreState>((s) => s.status == MoreStatus.loaded && s.features.isNotEmpty),
      ]),
    );
  });
}
