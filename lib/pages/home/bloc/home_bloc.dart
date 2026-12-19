import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/cinema_repository.dart';
import '../../../models/cinema.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final CinemaRepository _repository;

  HomeBloc(this._repository) : super(const HomeInitial()) {
    on<LoadHomeEvent>(_onLoadHome);
  }

  Future<void> _onLoadHome(
      LoadHomeEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(const HomeLoading());

    try {
      final List<Cinema> cinemas = await _repository.fetchCinemas();
      emit(HomeLoaded(cinemas));
    } catch (e) {
      debugPrint('Ошибка загрузки кинотеатров: $e');
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}
