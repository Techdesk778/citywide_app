import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_home_banners.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetHomeBanners getHomeBanners;

  HomeBloc({required this.getHomeBanners}) : super(HomeInitial()) {
    on<HomeStarted>((event, emit) {
      add(FetchHomeData());
    });

    on<FetchHomeData>(_onFetchHomeData);
  }

  Future<void> _onFetchHomeData(FetchHomeData event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    final result = await getHomeBanners(NoParams());
    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (banners) => emit(HomeLoaded(banners: banners)),
    );
  }
}
