import 'user_model.dart';

class Home {
<<<<<<< HEAD
  final int? id;
  final String title;
  final String description;
=======
  final int id;
  final String title;
  final String description;
  final String category;
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  final String governorate;
  final String city;
  final double area;
  final double pricePerDay;
  final double rating;
<<<<<<< HEAD
  final String? address;
  final UserModel? owner;
  final List<String> images;
  bool isFavorite;

  Home({
    this.id,
    required this.title,
    required this.description,
=======
  final List<String> images;
  final UserModel owner; // ✅ المالك
  bool isFavorite;

  Home({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    required this.governorate,
    required this.city,
    required this.area,
    required this.pricePerDay,
<<<<<<< HEAD
    required this.rating,
    this.address,
    this.owner,
    required this.images,
    this.isFavorite = false,
  });

  factory Home.fromJson(Map<String, dynamic> json) {
    return Home(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      governorate: json['governorate_name'] ?? '',
      city: json['city_name'] ?? '',
      area: double.tryParse(json['area'].toString()) ?? 0,
      pricePerDay: double.tryParse(json['daily_price'].toString()) ?? 0,
      rating: (json['average_rating'] ?? 0).toDouble(),
      address: json['address'] ?? '',
      images: (json['images'] is List && json['images'].isNotEmpty)
          ? (json['images'] as List).map((e) => e.toString()).toList()
          : [],
      owner: (json['user_id'] != null)
          ? UserModel(
        id: json['user_id'] ?? 0,
        name: json['user_name'] ?? '',
        imageUrl: json['user_image'] ?? '',
        phone: json['user_phone'] ?? '',
      )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "area": area,
      "daily_price": pricePerDay,
      "address": address,
      "city_name": city,
      "governorate_name": governorate,
      "images": images,
    };
  }
=======
    this.rating = 4.5,
    required this.images,
    required this.owner,
    this.isFavorite = false,
  });
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
