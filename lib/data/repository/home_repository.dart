import '../models/apartment_model.dart';

abstract class HomeRepository {
  /// Fetch top-rated apartments (from backend or mock)
  Future<List<ApartmentModel>> getTopRatedHomes();

  /// Optional: fetch all or by filters
  Future<List<ApartmentModel>> getHomesByFilter({
    String? city,
    String? region,
    String? priceCategory, // 'Cheap','Medium','Expensive'
    int? distanc,
  });
}
