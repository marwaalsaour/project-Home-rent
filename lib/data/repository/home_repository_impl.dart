<<<<<<< HEAD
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
=======
import '../models/home.dart';
import '../models/user_model.dart';

class HomeRepositoryImpl {
  Future<List<Home>> getHomes() async {
    await Future.delayed(const Duration(seconds: 1)); // محاكاة الشبكة

    final owner1 = UserModel(
      name: "Omar Khaled",
      phone: "+963991112233",
      imageUrl: "https://i.pravatar.cc/100?img=12",
    );

    final owner2 = UserModel(
      name: "Sara Ahmad",
      phone: "+963944556677",
      imageUrl: "https://i.pravatar.cc/100?img=25",
    );

    return [
      Home(
        id: 1,
        rating: 4.5,
        title: "Cozy Family House",
        description: "Beautiful 3-bedroom family house with garden.",
        category: "House",
        governorate: "Damascus",
        city: "Mazzeh",
        area: 80,
        pricePerDay: 100,
        images: [
          "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800",
        ],
        owner: owner1,
      ),
      Home(
        id: 2,
        rating: 4.8,
        title: "Luxury Villa",
        description: "Modern villa with private pool and parking.",
        category: "Villa",
        governorate: "Aleppo",
        city: "New City",
        area: 200,
        pricePerDay: 250,
        images: [
          "https://images.unsplash.com/photo-1600585154200-6ec2e9b78b9f?w=800",
        ],
        owner: owner2,
      ),
    ];
  }
}
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
