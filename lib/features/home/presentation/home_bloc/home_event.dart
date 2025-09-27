part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}
class LoadedHomeEvent extends HomeEvent {}
class NavItemClickEvent extends HomeEvent {
  final int index;
  NavItemClickEvent({required this.index});
}
