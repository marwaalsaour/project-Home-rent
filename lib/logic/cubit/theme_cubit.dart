import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(false); // false = Light mode, true = Dark mode

  void toggleTheme() => emit(!state);
}
