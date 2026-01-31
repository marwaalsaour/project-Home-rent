import 'dart:io';
import '../../core/api/api_service.dart';

class AuthRepository {
  final ApiService apiService;

  AuthRepository(this.apiService);

  Future<Map<String, dynamic>> registerUser({
    required String first_name,
    required String last_name,
    required String phone,
    required String birth_date,
    required String password,
    required String confirmPassword,
    required File profile_Image,
    required File id_card,
  }) async {
    return await apiService.registerUser(
      first_name: first_name,
      last_name: last_name,
      phone: phone,
      birth_date: birth_date,
      password: password,
      confirmPassword: confirmPassword,
      profile_Image: profile_Image,
      id_card: id_card,
    );
  }

  Future<Map<String, dynamic>> loginUser({
    required String phone,
    required String password,
  }) async {
    return await apiService.loginUser(phone: phone, password: password);
  }

  Future<Map<String, dynamic>> logoutUser(String token) async {
    return await apiService.logoutUser(token);
  }
}
