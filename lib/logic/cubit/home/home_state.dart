import '../../../data/models/home.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Home> homes;
  final List<Home>? allHomes;

  HomeLoaded(this.homes, {this.allHomes});
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
