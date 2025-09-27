part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitialState extends HomeState {}
final class HomeLoadingState extends HomeState {}
final class HomeFailureState extends HomeState {
  final String errorMessage;
  HomeFailureState({required this.errorMessage});
}
final class HomeSuccessState extends HomeState {
  final List users;
  HomeSuccessState({required this.users});
}

class NavUpdatedState extends HomeState {
  final int index;
  NavUpdatedState({required this.index});
}