
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/api/api_service.dart';
import '../../../data/models/home.dart';
import '../../../data/repository/home_repository_impl.dart';
import '../../cubit/profile/profile_cubit.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepositoryImpl repository;
  final ProfileCubit profileCubit;

  HomeCubit(this.repository, this.profileCubit) : super(HomeInitial());

  List<Home> allHomes = [];
  List<Home> filteredHomes = [];
  List<Home> myHomes = [];

  /// 🏠 تحميل جميع المنازل من قاعدة البيانات (تُستخدم في الصفحة الرئيسية)
  Future<void> loadHomes() async {
    emit(HomeLoading());
    try {
      allHomes = await repository.getHomes();
      filteredHomes = List.from(allHomes);
      emit(HomeLoaded(filteredHomes)); // ✅ عرض كل المنازل
    } catch (e) {
      emit(HomeError("❌ فشل تحميل المنازل: $e"));
    }
  }

  /// 🏘️ تحميل منازل المستخدم الحالي فقط (لعقاراتي)
  Future<void> loadMyHomes() async {
    emit(HomeLoading());
    try {
      final userId = profileCubit.userId;
      final homes = await repository.getHomes();

      if (userId != null) {
        myHomes = homes.where((h) => h.owner?.id == userId).toList();
      } else {
        myHomes = [];
      }

      emit(HomeLoaded(myHomes)); // ✅ فقط منازل المستخدم
    } catch (e) {
      emit(HomeError("❌ فشل تحميل عقاراتي: $e"));
    }
  }

  /// ➕ إضافة منزل جديد
  Future<void> addHomeToServer({
    required String title,
    required String description,
    required String address,
    required String area,
    required String cityId,
    required String governorateId,
    required String dailyPrice,
    List<File>? images,
  }) async {
    try {
      emit(HomeLoading());
      await repository.createHome(
        title: title,
        description: description,
        address: address,
        area: area,
        cityId: cityId,
        governorateId: governorateId,
        dailyPrice: dailyPrice,
        images: images,
      );

      await loadHomes(); // ✅ تحديث الصفحة الرئيسية
      await loadMyHomes(); // ✅ تحديث "عقاراتي"
    } catch (e) {
      emit(HomeError("❌ فشل إضافة المنزل: $e"));
    }
  }

  /// ✏️ تحديث بيانات منزل
  Future<void> updateHome({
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
    try {
      emit(HomeLoading());
      await repository.updateHome(
        id: id,
        title: title,
        description: description,
        address: address,
        area: area,
        cityId: cityId,
        governorateId: governorateId,
        dailyPrice: dailyPrice,
        images: images,
      );

      await loadHomes(); // ✅ تحديث الكل
      await loadMyHomes(); // ✅ تحديث الخاصة بالمستخدم
    } catch (e) {
      emit(HomeError("❌ فشل تحديث المنزل: $e"));
    }
  }

  /// 🗑️ حذف منزل
  Future<void> deleteHomeFromServer(int id) async {
    try {
      await repository.deleteHome(id);
      allHomes.removeWhere((h) => h.id == id);
      myHomes.removeWhere((h) => h.id == id);
      filteredHomes = List.from(allHomes);
      emit(HomeLoaded(filteredHomes));
    } catch (e) {
      emit(HomeError("❌ فشل حذف المنزل: $e"));
    }
  }

  /// 🔍 بحث في جميع المنازل
  void searchHomes(String query) {
    final search = query.toLowerCase();
    if (query.isEmpty) {
      filteredHomes = List.from(allHomes);
    } else {
      filteredHomes = allHomes.where((home) {
        return home.title.toLowerCase().contains(search) ||
            home.description.toLowerCase().contains(search) ||
            home.city.toLowerCase().contains(search) ||
            home.governorate.toLowerCase().contains(search);
      }).toList();
    }
    emit(HomeLoaded(filteredHomes));
  }

  /// 🔄 تحديث يدوي
  Future<void> refreshHomes() async => await loadHomes();

  /// 💖 المفضلة
  List<Home> get favoriteHomes => allHomes.where((h) => h.isFavorite).toList();


  Future<void> applyFilters(Map<String, dynamic> filters) async {
    emit(HomeLoading());
    try {
      final governorateId = filters['governorate_id'];
      final cityId = filters['city_id'];
      final minPrice = filters['minPrice'];
      final maxPrice = filters['maxPrice'];

      // ✅ إذا تم تحديد محافظة أو مدينة → استخدم /filter
      // ✅ إذا فقط السعر → استخدم /filter-price
      final homes = await repository.getFilteredApartments(
        governorateId: governorateId,
        cityId: cityId,
        minPrice: minPrice,
        maxPrice: maxPrice,
      );
      print("📤 الفلاتر المرسلة: $filters");

      if (homes.isEmpty) {
        emit(HomeError("❌ لا توجد شقق مطابقة للفلاتر المحددة"));
      } else {
        emit(HomeLoaded(homes));
      }
    } catch (e) {
      emit(HomeError("⚠️ فشل تطبيق الفلترة: $e"));
    }
  }


}
