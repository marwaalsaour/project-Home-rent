import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/home.dart';
import '../../../data/repository/home_repository_impl.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepositoryImpl repository;

  HomeCubit(this.repository) : super(HomeInitial());

  List<Home> allHomes = [];
  List<Home> filteredHomes = [];
  String currentCategory = "All";

  Future<void> loadHomes() async {
    emit(HomeLoading());
    try {
      allHomes = await repository.getHomes();
      filteredHomes = List.from(allHomes);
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
    }
    emit(HomeLoaded(filteredHomes));
  }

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
}
