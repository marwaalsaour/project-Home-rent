<<<<<<< HEAD

import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/api/api_service.dart';
import '../../../data/models/home.dart';
import '../../../data/repository/home_repository_impl.dart';
import '../../cubit/profile/profile_cubit.dart';
=======
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/home.dart';
import '../../../data/repository/home_repository_impl.dart';
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepositoryImpl repository;
<<<<<<< HEAD
  final ProfileCubit profileCubit;

  HomeCubit(this.repository, this.profileCubit) : super(HomeInitial());

  List<Home> allHomes = [];
  List<Home> filteredHomes = [];
  List<Home> myHomes = [];

  /// 🏠 تحميل جميع المنازل من قاعدة البيانات (تُستخدم في الصفحة الرئيسية)
=======

  HomeCubit(this.repository) : super(HomeInitial());

  List<Home> allHomes = [];
  List<Home> filteredHomes = [];
  String currentCategory = "All";

>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  Future<void> loadHomes() async {
    emit(HomeLoading());
    try {
      allHomes = await repository.getHomes();
      filteredHomes = List.from(allHomes);
<<<<<<< HEAD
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
=======
      emit(HomeLoaded(filteredHomes));
    } catch (e) {
      emit(HomeError("Failed to load homes: $e"));
    }
  }

  /// ✅ إضافة منزل جديد
  void addHome(Home home) {
    allHomes.add(home);
    filteredHomes = List.from(allHomes);
    emit(HomeLoaded(filteredHomes));
  }

  /// ✅ تعديل منزل
  void updateHome(Home updatedHome) {
    final index = allHomes.indexWhere((h) => h.id == updatedHome.id);
    if (index != -1) {
      allHomes[index] = updatedHome;
      filteredHomes = List.from(allHomes);
      emit(HomeLoaded(filteredHomes));
    }
  }

  /// ✅ حذف منزل
  void deleteHome(int id) {
    allHomes.removeWhere((h) => h.id == id);
    filteredHomes = List.from(allHomes);
    emit(HomeLoaded(filteredHomes));
  }

  /// 🔍 البحث
  void searchHomes(String query) {
    final search = query.toLowerCase();
    if (query.isEmpty) {
      filterByCategory(currentCategory);
      return;
    }
    filteredHomes = allHomes.where((home) {
      return home.title.toLowerCase().contains(search) ||
          home.description.toLowerCase().contains(search) ||
          home.city.toLowerCase().contains(search) ||
          home.governorate.toLowerCase().contains(search);
    }).toList();
    emit(HomeLoaded(filteredHomes));
  }

  List<Home> get favoriteHomes => allHomes.where((h) => h.isFavorite).toList();

  void filterByCategory(String category) {
    currentCategory = category;
    if (category == "All") {
      filteredHomes = List.from(allHomes);
    } else {
      filteredHomes = allHomes
          .where((h) => h.category.toLowerCase() == category.toLowerCase())
          .toList();
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    }
    emit(HomeLoaded(filteredHomes));
  }

<<<<<<< HEAD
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


=======
  void applyFilters(Map<String, dynamic> filters) {
    List<Home> temp = List.from(allHomes);
    if (filters["city"] != null) {
      temp = temp.where((h) => h.governorate == filters["city"]).toList();
    }
    if (filters["region"] != null) {
      temp = temp.where((h) => h.city == filters["region"]).toList();
    }
    if (filters["minPrice"] != null && filters["maxPrice"] != null) {
      temp = temp
          .where(
            (h) =>
                h.pricePerDay >= filters["minPrice"] &&
                h.pricePerDay <= filters["maxPrice"],
          )
          .toList();
    }
    if (filters["minArea"] != null && filters["maxArea"] != null) {
      temp = temp
          .where(
            (h) => h.area >= filters["minArea"] && h.area <= filters["maxArea"],
          )
          .toList();
    }
    filteredHomes = temp;
    emit(HomeLoaded(filteredHomes));
  }
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
