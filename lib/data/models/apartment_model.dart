class ApartmentModel {
  final String id;
  final String title;
  final String governorate;
  final String city;
  final double price;
  final double rating;
  final String image;
  final int area;

  ApartmentModel({
    required this.id,
    required this.title,
    required this.city,
    required this.governorate,
    required this.price,
    required this.rating,
    required this.image,
    required this.area,
  });

  factory ApartmentModel.fromJson(Map<String, dynamic> json) {
    return ApartmentModel(
      id: json['id'].toString(),
      title: json['title'],
      city: json['city'],
      governorate: json['governorate'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      image: json['image'],
      area: json['area'],
    );
  }
}
