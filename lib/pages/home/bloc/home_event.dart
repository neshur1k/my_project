part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

final class LoadHomeEvent extends HomeEvent {
  const LoadHomeEvent();
}
