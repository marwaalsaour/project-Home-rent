import 'home.dart';
<<<<<<< HEAD
import 'user_model.dart';

class Booking {
  final String id;
  final Home? home;
  final UserModel? user;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  String status;

  Booking({
    required this.id,
    this.home,
    this.user,
=======

class Booking {
  final String id;
  final Home home;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  String status; // current - past - cancelled
  double? rating; // ⭐ تقييم المستخدم بعد انتهاء الإقامة

  Booking({
    required this.id,
    required this.home,
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.status,
<<<<<<< HEAD
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'].toString(),
      home: json['apartment'] != null
          ? Home.fromJson(json['apartment'])
          : null,
      user: json['user'] != null
          ? UserModel.fromJson(json['user'])
          : null, // ✅ نقرأ المستخدم من JSON
      startDate: DateTime.parse(json['start_date']),
      endDate: DateTime.parse(json['end_date']),
      totalPrice: (json['total_price'] ?? 0).toDouble(),
      status: json['status'] ?? "pending",
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'apartment': home?.toJson(),
    'user': user?.toJson(),
    'start_date': startDate.toIso8601String(),
    'end_date': endDate.toIso8601String(),
    'total_price': totalPrice,
    'status': status,
  };
}



class BookingHome {
  final int id;
  final String title;
  final String city;
  final String governorate;
  final List<String> images;

  BookingHome({
    required this.id,
    required this.title,
    required this.city,
    required this.governorate,
    required this.images,
  });

  factory BookingHome.fromJson(Map<String, dynamic> json) {
    return BookingHome(
      id: json['id'],
      title: json['title'] ?? '',
      city: json['city'] ?? '',
      governorate: json['governorate'] ?? '',
      images: (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
    );
  }
}

=======
    this.rating,
  });
}
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
