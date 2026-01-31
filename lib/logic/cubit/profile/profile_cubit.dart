<<<<<<< HEAD
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rent/core/api/api_service.dart';
import 'package:rent/core/storage/auth_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile_state.dart';

const String serverBaseUrl = "http://192.168.8.101:8000";

class ProfileCubit extends Cubit<ProfileState> {
  final ApiService apiService;
  int? userId; // ✅ نحتفظ بـ userId هنا للوصول إليه من HomeCubit

  ProfileCubit(this.apiService) : super(ProfileInitial());

  /// 🧩 تحميل بيانات المستخدم من API أو التخزين المحلي
  Future<void> loadProfile() async {
    try {
      emit(ProfileLoading());
      final prefs = await SharedPreferences.getInstance();

      final cachedName = prefs.getString("user_name");
      final cachedPhone = prefs.getString("user_phone");
      final cachedImage = prefs.getString("user_image");
      final cachedIsOwner = prefs.getBool("user_is_owner");
      final cachedId = prefs.getInt("user_id");

      if (cachedName != null && cachedPhone != null && cachedId != null) {
        userId = cachedId;
        emit(ProfileLoaded(
          name: cachedName,
          phone: cachedPhone,
          imageUrl: cachedImage ?? "",
          isOwner: cachedIsOwner ?? false,
        ));
      }

      final token = await AuthStorage.getToken();
      if (token == null) throw Exception("User not logged in");

      final data = await apiService.getProfile(token);
      final user = data['user'] ?? data;

      userId = user['id']; // ✅ حفظ الـ id
      final name =
      "${user['first_name'] ?? ''} ${user['last_name'] ?? ''}".trim();
      final phone = user['phone'] ?? '';
      final imageUrl = user['profile_image'] != null
          ? "$serverBaseUrl/storage/${user['profile_image']}"
          : "";
      final isOwner = user['is_owner'] ?? false;

      // ✅ حفظ البيانات محليًا
      await prefs.setInt("user_id", userId ?? 0);
      await prefs.setString("user_name", name);
      await prefs.setString("user_phone", phone);
      await prefs.setString("user_image", imageUrl);
      await prefs.setBool("user_is_owner", isOwner);

      emit(ProfileLoaded(
        name: name,
        phone: phone,
        imageUrl: imageUrl,
        isOwner: isOwner,
      ));
    } catch (e) {
      emit(ProfileError("❌ Failed to load profile: $e"));
    }
  }

  /// 🧩 تحديث الملف الشخصي
  Future<void> updateProfile({
    String? firstName,
    String? lastName,
    String? phone,
    File? profileImage,
  }) async {
    try {
      emit(ProfileLoading());
      final token = await AuthStorage.getToken();
      if (token == null) throw Exception("Missing token");

      final data = await apiService.updateProfile(
        token: token,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        profileImage: profileImage,
      );

      final updatedUser = data['user'] ?? data;

      userId = updatedUser['id']; // ✅ تحديث id عند التحديث
      final name =
      "${updatedUser['first_name'] ?? ''} ${updatedUser['last_name'] ?? ''}"
          .trim();
      final phoneNum = updatedUser['phone'] ?? '';
      final imageUrl = updatedUser['profile_image'] != null
          ? "$serverBaseUrl/storage/${updatedUser['profile_image']}"
          : "";
      final isOwner = updatedUser['is_owner'] ?? false;

      // ✅ حفظ البيانات
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt("user_id", userId ?? 0);
      await prefs.setString("user_name", name);
      await prefs.setString("user_phone", phoneNum);
      await prefs.setString("user_image", imageUrl);
      await prefs.setBool("user_is_owner", isOwner);

      emit(ProfileLoaded(
        name: name,
        phone: phoneNum,
        imageUrl: imageUrl,
        isOwner: isOwner,
      ));
    } catch (e) {
      emit(ProfileError("❌ Failed to update profile: $e"));
    }
  }

  /// 🚪 تسجيل الخروج
  Future<void> logout() async {
    try {
      final token = await AuthStorage.getToken();
      if (token != null) {
        await apiService.logoutUser(token);
      }
      await AuthStorage.clearToken();

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear(); // ✅ حذف كل البيانات

      userId = null;
      emit(ProfileInitial());
    } catch (e) {
      emit(ProfileError("Logout failed: $e"));
=======
import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  Future<void> loadProfile() async {
    try {
      emit(ProfileLoading());
      await Future.delayed(const Duration(seconds: 1)); // محاكاة انتظار API

      emit(
        ProfileLoaded(
          name: "Alex Doe",
          phone: "+1 123-456-7890",
          imageUrl: "https://i.pravatar.cc/300?img=5",
          isOwner: true,
        ),
      );
    } catch (e) {
      emit(ProfileError("Failed to load profile: $e"));
    }
  }

  // ✏️ تعديل البيانات الشخصية (لاحقًا)
  Future<void> updateProfile({
    required String name,
    required String phone,
  }) async {
    try {
      emit(ProfileLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(
        ProfileLoaded(
          name: name,
          phone: phone,
          imageUrl: "https://i.pravatar.cc/300?img=5",
          isOwner: true,
        ),
      );
    } catch (e) {
      emit(ProfileError("Failed to update profile: $e"));
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    }
  }
}
