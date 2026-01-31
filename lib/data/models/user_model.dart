<<<<<<< HEAD
import 'dart:convert';

class UserModel {
  final int id;
=======
class UserModel {
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  final String name;
  final String phone;
  final String? imageUrl;

<<<<<<< HEAD
  UserModel({
    required this.id,
    required this.name,
    required this.phone,
    this.imageUrl,
  });

  /// 🟢 إنشاء كائن من JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: "${json['first_name'] ?? ''} ${json['last_name'] ?? ''}".trim(),
      phone: json['phone'] ?? '',
      imageUrl: json['profile_image'],
    );
  }

  /// 🟢 تحويل الكائن إلى JSON (للحفظ المحلي أو الإرسال)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'profile_image': imageUrl,
    };
  }

  /// 🟢 نسخة معدلة (copyWith) لتحديث صورة أو اسم فقط بدون فقد البيانات
  UserModel copyWith({
    int? id,
    String? name,
    String? phone,
    String? imageUrl,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  /// 🟢 تحويل الكائن إلى نص (لتخزينه في SharedPreferences)
  String toRawJson() => jsonEncode(toJson());

  /// 🟢 استرجاع الكائن من نص JSON
  factory UserModel.fromRawJson(String str) =>
      UserModel.fromJson(jsonDecode(str));
=======
  UserModel({required this.name, required this.phone, this.imageUrl});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      phone: json['phone'],
      imageUrl: json['image'],
    );
  }
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
