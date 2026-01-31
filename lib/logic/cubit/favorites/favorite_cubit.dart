import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/home.dart';

class FavoriteCubit extends Cubit<List<Home>> {
  FavoriteCubit() : super([]);

  void toggleFavorite(Home home) {
    if (state.contains(home)) {
      emit(List.from(state)..remove(home));
    } else {
      emit(List.from(state)..add(home));
    }
  }

  bool isFavorite(Home home) => state.contains(home);
}
