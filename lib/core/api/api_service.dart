import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';

class ApiService {
  static const String baseUrl = "http://192.168.50.178:8000/api/";

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      headers: {"Accept": "application/json"},
    ),
  );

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
    final formData = FormData.fromMap({
      'first_name': first_name,
      'last_name': last_name,
      'phone': phone,
      'birth_date': birth_date,
      'password': password,
      'password_confirmation': confirmPassword,
      'profile_image': await MultipartFile.fromFile(profile_Image.path),
      'id_card': await MultipartFile.fromFile(profile_Image.path),
    });

    try {
      final response = await _dio.post("/register", data: formData);
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<Map<String, dynamic>> loginUser({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        "/login",
        queryParameters: {"phone": phone, "password": password},
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<Map<String, dynamic>> logoutUser(String token) async {
    try {
      final response = await _dio.post(
        "/logout",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  String _handleError(DioException e) {
    if (e.response != null && e.response!.data is Map<String, dynamic>) {
      return e.response!.data['message'] ?? "Server error";
    }
    return e.message ?? "Unknown error";
  }
}
