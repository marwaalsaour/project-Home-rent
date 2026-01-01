class ApartmentModel {
  final String id;
  final String title;
  final String city;
  final String region;
  final double price;
  final double rating;
  final String image;
  final int distanc;

  ApartmentModel({
    required this.id,
    required this.title,
    required this.city,
    required this.region,
    required this.price,
    required this.rating,
    required this.image,
    required this.distanc,
  });

  factory ApartmentModel.fromJson(Map<String, dynamic> json) {
    return ApartmentModel(
      id: json['id'].toString(),
      title: json['title'],
      city: json['city'],
      region: json['region'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      image: json['image'],
      distanc: json['distanc'],
    );
  }
}
