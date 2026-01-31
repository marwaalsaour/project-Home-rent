<<<<<<< HEAD
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rent/core/storage/auth_storage.dart';

class ApiService {
  static const String baseUrl = "http://192.168.43.234:8000/api/";
=======
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';

class ApiService {
  static const String baseUrl = "http://192.168.50.178:8000/api/";
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
<<<<<<< HEAD
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30  ),
=======
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
      headers: {"Accept": "application/json"},
    ),
  );

<<<<<<< HEAD

  // ================== AUTH ==================

=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
      'id_card': await MultipartFile.fromFile(id_card.path),
    });

    try {
      final response = await _dio.post("register", data: formData);

      // ✅ حفظ التوكن مباشرة بعد التسجيل
      if (response.data['token'] != null) {
        await AuthStorage.saveToken(response.data['token']);
      }

=======
      'id_card': await MultipartFile.fromFile(profile_Image.path),
    });

    try {
      final response = await _dio.post("/register", data: formData);
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
      print("🔗 Sending request to: ${_dio.options.baseUrl}login");
      final response = await _dio.post(
        "login",
        data: {"phone": phone, "password": password},
      );

      // ✅ حفظ التوكن بعد تسجيل الدخول
      if (response.data['token'] != null) {
        await AuthStorage.saveToken(response.data['token']);
      }

=======
      final response = await _dio.post(
        "/login",
        queryParameters: {"phone": phone, "password": password},
      );
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<Map<String, dynamic>> logoutUser(String token) async {
    try {
<<<<<<< HEAD
      final token = await AuthStorage.getToken();
      final response = await _dio.post(
        "logout",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      // ✅ إزالة التوكن عند تسجيل الخروج
      await AuthStorage.clearToken();

      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  // ================== PROFILE ==================

  Future<Map<String, dynamic>> getProfile(String token) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.get(
        "user",
=======
      final response = await _dio.post(
        "/logout",
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

<<<<<<< HEAD
  Future<Map<String, dynamic>> updateProfile({
    String? firstName,
    String? lastName,
    String? phone,
    File? profileImage,
    required String token,
  }) async {
    final token = await AuthStorage.getToken();
    final formData = FormData();

    if (firstName != null) formData.fields.add(MapEntry('first_name', firstName));
    if (lastName != null) formData.fields.add(MapEntry('last_name', lastName));
    if (phone != null) formData.fields.add(MapEntry('phone', phone));
    if (profileImage != null) {
      formData.files.add(
        MapEntry('profile_image', await MultipartFile.fromFile(profileImage.path)),
      );
    }

    try {
      final response = await _dio.post(
        "profile/update",
        data: formData,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }


  // ================== APARTMENTS ==================

  Future<List<dynamic>> getApartments() async {
    try {
      final response = await _dio.get("apartments");
      return response.data['data'] ?? [];
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<Map<String, dynamic>> createApartment({
    required String title,
    required String description,
    required String address,
    required String area,
    required String cityId,
    required String governorateId,
    required String dailyPrice,
    List<File>? images,
  }) async {
    final token = await AuthStorage.getToken();
    final formData = FormData.fromMap({
      "title": title,
      "description": description,
      "address": address,
      "area": area,
      "city_id": cityId,
      "governorate_id": governorateId,
      "daily_price": dailyPrice,
      if (images != null && images.isNotEmpty)
        for (int i = 0; i < images.length; i++)
          'image${i + 1}': await MultipartFile.fromFile(images[i].path),
    });

    try {
      final response = await _dio.post(
        "apartments",
        data: formData,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<Map<String, dynamic>> deleteApartment(int id) async {
    final token = await AuthStorage.getToken();
    try {
      final response = await _dio.delete(
        "apartments/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }





  // ================== BOOKINGS ==================


  Future<Map<String, dynamic>> addBooking({
    required int apartmentId,
    required String startDate,
    required String endDate,
  }) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.post(
        "apartments/$apartmentId/book",
        data: {"start_date": startDate, "end_date": endDate},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }


  Future<List<dynamic>> getUserBookings() async {
    try {
      final token = await AuthStorage.getToken();
      if (token == null) throw Exception("لم يتم العثور على التوكن");

      final response = await _dio.get(
        "bookings",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      if (response.statusCode == 401) {
        throw Exception("انتهت صلاحية الجلسة، يرجى تسجيل الدخول مجددًا");
      }

      return response.data['data'] ?? [];
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }



  Future<Map<String, dynamic>> cancelBooking(int bookingId) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.put(
        "bookings/$bookingId/cancel",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<void> createBooking({
    required int apartmentId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final response = await _dio.post(
        'apartments/$apartmentId/book',
        data: {
          'start_date': startDate.toIso8601String(),
          'end_date': endDate.toIso8601String(),
        },
      );

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw Exception('فشل إنشاء الحجز');
      }
    } catch (e) {
      throw Exception('حدث خطأ أثناء إنشاء الحجز: $e');
    }
  }

  // 🏠 الحصول على حجوزات المستخدم
  Future<List<dynamic>> fetchUserBookings() async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.get(
        "bookings/user",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data['data'] ?? [];
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

// ➕ إنشاء حجز جديد
  Future<Map<String, dynamic>> makeBooking({
    required int apartmentId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.post(
        "apartments/$apartmentId/bookings",
        data: {
          "start_date": startDate.toIso8601String(),
          "end_date": endDate.toIso8601String(),
        },
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        return e.response!.data; // يحتوي على الرسالة من Laravel
      }
      throw Exception("فشل الاتصال بالخادم");
    }
  }

  // ✅ إنشاء حجز جديد
  Future<Map<String, dynamic>> createBookingRequest({
    required int apartmentId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.post(
        "apartments/$apartmentId/book",
        data: {
          "start_date": startDate.toIso8601String(),
          "end_date": endDate.toIso8601String(),
        },
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        return e.response!.data;
      }
      throw Exception("فشل الاتصال بالخادم");
    }
  }

// ✅ إلغاء الحجز
  Future<Map<String, dynamic>> cancelBookingRequest(int bookingId) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.put(
        "bookings/$bookingId/cancel",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }
  // ✅ الموافقة على الحجز
  Future<Map<String, dynamic>> approveBooking(int bookingId) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.put(
        "bookings/$bookingId/approve",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

// ❌ رفض الحجز
  Future<Map<String, dynamic>> rejectBooking(int bookingId) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.put(
        "bookings/$bookingId/reject",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }


// ✅ إرسال تقييم
  Future<Map<String, dynamic>> rateBooking({
    required int bookingId,
    required double rating,
  }) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.post(
        "bookings/$bookingId/rate",
        data: {"rating": rating},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }





  // ================== WALLET ==================

  Future<Map<String, dynamic>> getWalletBalance() async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.get(
        "wallet",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<Map<String, dynamic>> addFunds(double amount) async {
    try {
      final token = await AuthStorage.getToken();
      final response = await _dio.post(
        "wallet/add-funds",
        data: {"amount": amount},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }
  Future<List<dynamic>> getFilteredApartments({
    int? governorateId,
    int? cityId,
    double? minPrice,
    double? maxPrice, double? minArea, double? maxArea,
  }) async {
    try {
      final Map<String, dynamic> params = {};

      if (governorateId != null) params['governorate_id'] = governorateId;
      if (cityId != null) params['city_id'] = cityId;
      if (minPrice != null) params['min_price'] = minPrice.toInt();
      if (maxPrice != null) params['max_price'] = maxPrice.toInt();

      // 🧭 اختيار المسار
      String endpoint;
      if (governorateId != null || cityId != null) {
        endpoint = "apartments/filter";

      } else {
        endpoint = "apartments/filter-price";

      }

      print("📡 الاتصال بـ $endpoint => $params");

      final response = await _dio.get(endpoint, queryParameters: params);

      print("📥 الرد: ${response.data}");
      return response.data['data'] ?? [];
    } on DioException catch (e) {
      print("❌ فشل الاتصال: ${e.response?.data}");
      throw Exception(_handleError(e));
    }
  }


  // ================== ERROR HANDLER ==================
=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  String _handleError(DioException e) {
    if (e.response != null && e.response!.data is Map<String, dynamic>) {
      return e.response!.data['message'] ?? "Server error";
    }
    return e.message ?? "Unknown error";
<<<<<<< HEAD

  }

=======
  }
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
