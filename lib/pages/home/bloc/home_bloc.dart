import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../mock/cinemas_data.dart';
import '../../../models/cinema.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<LoadHomeEvent>(_onLoadHome);
  }

  Future<void> _onLoadHome(
      LoadHomeEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(const HomeLoading());

    try {
      await Future.delayed(
        const Duration(milliseconds: 500),
      );

      emit(HomeLoaded(cinemas));
    } catch (e) {
      emit(
        const HomeError('Не удалось загрузить данные'),
      );
    }
  }
}
