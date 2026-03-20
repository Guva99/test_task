part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class GetDataEvent extends HomeEvent {}

class SortDataByPriceEvent extends HomeEvent {
  final bool descending;

  SortDataByPriceEvent({this.descending = true});
}
