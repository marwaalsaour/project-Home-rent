import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rent/core/api/api_service.dart';
import '../models/home.dart';

class HomeRepositoryImpl {
  final ApiService _api = ApiService();
  final Dio _dio = Dio();


  /// 🏠 جلب كل الشقق من السيرفر
  Future<List<Home>> getHomes() async {
    try {
      final data = await _api.getApartments();
      return data.map<Home>((e) => Home.fromJson(e)).toList();
    } catch (e) {
      throw Exception("❌ فشل تحميل المنازل: $e");
    }
  }

  /// ➕ إنشاء شقة جديدة
  Future<Home> createHome({
    required String title,
    required String description,
    required String address,
    required String area,
    required String cityId,
    required String governorateId,
    required String dailyPrice,
    List<File>? images,
  }) async {
    final response = await _api.createApartment(
      title: title,
      description: description,
      address: address,
      area: area,
      cityId: cityId,
      governorateId: governorateId,
      dailyPrice: dailyPrice,
      images: images,
    );

    final newHomeData = response['apartment'] ?? response['data'] ?? response;
    return Home.fromJson(newHomeData);
  }

  /// ✏️ تعديل شقة موجودة
  Future<Home> updateHome({
    required int id,
    required String title,
    required String description,
    required String address,
    required String area,
    required String cityId,
    required String governorateId,
    required String dailyPrice,
    List<File>? images,
  }) async {
    final response = await _api.createApartment(
      // 🔹 نستخدم نفس المسار للـ update (Laravel يسمح بالـ PUT أو POST)
      title: title,
      description: description,
      address: address,
      area: area,
      cityId: cityId,
      governorateId: governorateId,
      dailyPrice: dailyPrice,
      images: images,
    );

    final updatedData = response['apartment'] ?? response['data'] ?? response;
    return Home.fromJson(updatedData);
  }

  /// 🗑️ حذف شقة من السيرفر
  Future<void> deleteHome(int id) async {
    await _api.deleteApartment(id);
  }

  Future<List<Home>> getFilteredApartments({
    int? governorateId,
    int? cityId,
    double? minPrice,
    double? maxPrice,
    double? minArea,
    double? maxArea,
  }) async {
    final data = await _api.getFilteredApartments(
      governorateId: governorateId,
      cityId: cityId,
      minPrice: minPrice,
      maxPrice: maxPrice,
      minArea: minArea,
      maxArea: maxArea,
    );
    return data.map<Home>((e) => Home.fromJson(e)).toList();
  }


}