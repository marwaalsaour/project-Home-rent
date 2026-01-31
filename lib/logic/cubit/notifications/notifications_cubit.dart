import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/notification_model.dart';
import '../../../data/models/user_model.dart';
import '../../../data/models/home.dart';
import '../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../l10n/app_localizations.dart';
import 'notification_state.dart' hide AppNotification;

class NotificationCubit extends Cubit<NotificationState> {
  final List<AppNotification> _notifications = [];

  NotificationCubit() : super(NotificationInitial());

  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  void sendNotificationToUser({
    required BuildContext context,
    required UserModel sender,
    required UserModel receiver,
    required Home home,
  }) {
    final t = AppLocalizations.of(context)!;

    final newNotification = AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      sender: sender,
      receiver: receiver,
      title: t.newBookingRequest,
      message: "${sender.name} ${t.hasBookedHome} ${home.title}",
      home: home,
      date: DateTime.now(),
      status: "pending",
      isRead: false,
    );

    _notifications.insert(0, newNotification);
    emit(NotificationLoaded(List.from(_notifications)));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${t.newBookingNotification(home.title)}"),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }

  /// ✅ قبول الحجز (تغيير الحالة إلى accepted)
  void approveNotification(AppNotification notification, BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final index = _notifications.indexWhere((n) => n.id == notification.id);

    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(
        status: "accepted",
        isRead: true,
      );
      emit(NotificationLoaded(List.from(_notifications)));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.bookingApproved),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  /// ❌ رفض الحجز + استرجاع المبلغ
  void rejectNotification(
    AppNotification notification,
    WalletCubit walletCubit,
    double totalAmount,
    BuildContext context,
  ) {
    final t = AppLocalizations.of(context)!;
    final index = _notifications.indexWhere((n) => n.id == notification.id);

    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(
        status: "rejected",
        isRead: true,
      );

      walletCubit.addFunds(totalAmount);
      emit(NotificationLoaded(List.from(_notifications)));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.bookingRejected),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  /// 🔁 تحميل الإشعارات (عند فتح الصفحة)
  void loadNotifications() {
    emit(NotificationLoaded(List.from(_notifications)));
  }
}
