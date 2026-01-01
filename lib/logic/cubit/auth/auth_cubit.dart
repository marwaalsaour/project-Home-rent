import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';
import '../../../data/repository/auth_repository.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(AuthInitial());

  Future<void> register({
    required String first_name,
    required String last_name,
    required String phone,
    required String birth_date,
    required String password,
    required String confirmPassword,
    required File profile_image,
    required File id_card,
  }) async {
    emit(AuthLoading());
    try {
      final result = await repository.registerUser(
        first_name: first_name,
        last_name: last_name,
        phone: phone,
        birth_date: birth_date,
        password: password,
        confirmPassword: confirmPassword,
        profile_Image: profile_image,
        id_card: id_card,
      );

      emit(AuthSuccess(result));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> login({required String phone, required String password}) async {
    emit(AuthLoading());
    try {
      final result = await repository.loginUser(
        phone: phone,
        password: password,
      );

      emit(AuthSuccess(result));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout(String token) async {
    emit(AuthLoading());
    try {
      final result = await repository.logoutUser(token);
      emit(AuthSuccess(result));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
