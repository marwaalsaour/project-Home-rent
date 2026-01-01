class UserModel {
  final String name;
  final String phone;
  final String? imageUrl;

  UserModel({required this.name, required this.phone, this.imageUrl});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      phone: json['phone'],
      imageUrl: json['image'],
    );
  }
}
