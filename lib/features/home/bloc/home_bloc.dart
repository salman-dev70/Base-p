import 'package:base_project_with_bloc/features/home/bloc/home_event.dart';
import 'package:base_project_with_bloc/features/home/bloc/home_state.dart';
import 'package:base_project_with_bloc/features/home/repository/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repo;
  HomeBloc(this.repo) : super(const HomeState()) {
    on<LoadHomeData>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      final data = await repo.getHomeData();

      emit(
        state.copyWith(
          banners: data.banners,
          categories: data.categories,

          products: data.products,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }
}
