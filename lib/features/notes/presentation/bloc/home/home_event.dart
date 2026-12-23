part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

final class HomeFetchEvent extends HomeEvent {
  const HomeFetchEvent();
}
