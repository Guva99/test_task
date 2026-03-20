part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  HomeState();
}

final class HomeInitial extends HomeState {}
final class HomeLoadingState extends HomeState {}

final class HomeSuccessState extends HomeState {
  final List<FlatEntity> flatEntity;

  HomeSuccessState(this.flatEntity);
}
