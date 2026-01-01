import 'home.dart';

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
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.status,
    this.rating,
  });
}
