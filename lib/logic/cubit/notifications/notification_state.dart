import '../../../data/models/home.dart';
import '../../../data/models/user_model.dart';

abstract class NotificationState {}

class NotificationInitial extends NotificationState {}

class NotificationLoaded extends NotificationState {
  final List<AppNotification> notifications;
  NotificationLoaded(this.notifications);
}

class NotificationError extends NotificationState {
  final String message;
  NotificationError(this.message);
}

/// 🔔 نموذج الإشعار
class AppNotification {
  final String id;
  final String title;
  final String message;
  final UserModel sender;
  final Home home;
  final DateTime date;
  String status; // pending / accepted / rejected

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.sender,
    required this.home,
    required this.date,
    this.status = "pending",
  });
}
