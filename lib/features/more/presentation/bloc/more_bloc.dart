import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_more_features.dart';
import 'more_event.dart';
import 'more_state.dart';

class MoreBloc extends Bloc<MoreEvent, MoreState> {
  final GetMoreFeatures getMoreFeatures;

  MoreBloc({required this.getMoreFeatures}) : super(const MoreState()) {
    on<FetchMoreFeaturesEvent>(_onFetchMoreFeatures);
  }

  Future<void> _onFetchMoreFeatures(FetchMoreFeaturesEvent event, Emitter<MoreState> emit) async {
    emit(state.copyWith(status: MoreStatus.loading));
    final res = await getMoreFeatures(NoParams());
    res.fold(
      (f) => emit(state.copyWith(status: MoreStatus.failure, errorMessage: f.message)),
      (features) => emit(state.copyWith(status: MoreStatus.loaded, features: features)),
    );
  }
}
