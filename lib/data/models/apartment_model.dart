class ApartmentModel {
  final String id;
  final String title;
<<<<<<< HEAD
  final String governorate;
  final String city;
  final double price;
  final double rating;
  final String image;
  final int area;
=======
  final String city;
  final String region;
  final double price;
  final double rating;
  final String image;
  final int distanc;
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

  ApartmentModel({
    required this.id,
    required this.title,
    required this.city,
<<<<<<< HEAD
    required this.governorate,
    required this.price,
    required this.rating,
    required this.image,
    required this.area,
=======
    required this.region,
    required this.price,
    required this.rating,
    required this.image,
    required this.distanc,
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  });

  factory ApartmentModel.fromJson(Map<String, dynamic> json) {
    return ApartmentModel(
      id: json['id'].toString(),
      title: json['title'],
      city: json['city'],
<<<<<<< HEAD
      governorate: json['governorate'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      image: json['image'],
      area: json['area'],
=======
      region: json['region'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      image: json['image'],
      distanc: json['distanc'],
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    );
  }
}
