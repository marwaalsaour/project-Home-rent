import 'user_model.dart';
import 'home.dart';

class AppNotification {
  final String id;
  final UserModel sender;
  final UserModel receiver;
  final String title;
  final String message;
  final Home home;
  final DateTime date;
  final String status; // pending, accepted, rejected
  final bool isRead;

  AppNotification({
    required this.id,
    required this.sender,
    required this.receiver,
    required this.title,
    required this.message,
    required this.home,
    required this.date,
    required this.status,
    required this.isRead,
  });

  AppNotification copyWith({String? status, bool? isRead}) {
    return AppNotification(
      id: id,
      sender: sender,
      receiver: receiver,
      title: title,
      message: message,
      home: home,
      date: date,
      status: status ?? this.status,
      isRead: isRead ?? this.isRead,
    );
  }
}
