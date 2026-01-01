import 'user_model.dart';

class Home {
  final int id;
  final String title;
  final String description;
  final String category;
  final String governorate;
  final String city;
  final double area;
  final double pricePerDay;
  final double rating;
  final List<String> images;
  final UserModel owner; // ✅ المالك
  bool isFavorite;

  Home({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.governorate,
    required this.city,
    required this.area,
    required this.pricePerDay,
    this.rating = 4.5,
    required this.images,
    required this.owner,
    this.isFavorite = false,
  });
}
