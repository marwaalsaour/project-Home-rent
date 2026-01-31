import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/booking_model.dart';
import '../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../logic/cubit/notifications/notification_state.dart';
import '../../../logic/cubit/notifications/notifications_cubit.dart';
import '../../../logic/cubit/profile/booking_cubit.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/app_widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          if (state is NotificationInitial ||
              (state is NotificationLoaded && state.notifications.isEmpty)) {
            return Center(
              child: Text(
                t.noNotifications,
                style: TextStyle(color: theme.hintColor),
              ),
            );
          }

          if (state is NotificationLoaded) {
            final walletCubit = context.read<WalletCubit>();
            final bookingCubit = context.read<BookingCubit>();
            final notifications = state.notifications;

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              itemBuilder: (context, i) {
                final n = notifications[i];
                Color cardColor;

                if (n.status == "accepted") {
                  cardColor = Colors.green.shade50;
                } else if (n.status == "rejected") {
                  cardColor = Colors.red.shade50;
                } else {
                  cardColor = theme.cardColor;
                }

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: cardColor,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                        n.sender.imageUrl ??
                            "https://via.placeholder.com/100x100",
                      ),
                    ),
                    title: Text(
                      n.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(n.message),
                          const SizedBox(height: 4),
                          Text(
                            "${t.date}: ${n.date.toLocal()}".split('.')[0],
                            style: TextStyle(
                              color: theme.hintColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    trailing: _buildNotificationActions(
                      context,
                      n,
                      walletCubit,
                      bookingCubit,
                      t,
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  /// ✅ الأزرار باستخدام AppActionButton من widgets
  Widget _buildNotificationActions(
    BuildContext context,
    dynamic notification,
    WalletCubit walletCubit,
    BookingCubit bookingCubit,
    AppLocalizations t,
  ) {
    final notificationCubit = context.read<NotificationCubit>();

    // 🟡 إشعار بانتظار الموافقة
    if (notification.status == "pending") {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ✅ زر القبول
<<<<<<< HEAD

          const SizedBox(width: 8),

          // ✅ زر القبول
=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
          AppActionButton(
            label: t.accept,
            icon: Icons.check_circle,
            color: Colors.green,
<<<<<<< HEAD
            onPressed: () async {
              // ✅ تغيير حالة الإشعار إلى "مقبول"
              notificationCubit.approveNotification(notification, context);

              // ✅ إنشاء الحجز المرتبط بهذا الإشعار
              await bookingCubit.createBooking(
                home: notification.home, // ✅ أضف هذا السطر المهم
                startDate: DateTime.now(),
                endDate: DateTime.now().add(const Duration(days: 3)),
                totalPrice: notification.home.pricePerDay.toDouble(),
                walletCubit: walletCubit,
              );

              // ✅ إرسال إشعار للمستأجر بأن الحجز تمت الموافقة عليه
=======
            onPressed: () {
              // تغيير الحالة إلى "مقبول"
              notificationCubit.approveNotification(notification, context);

              // إضافة الحجز إلى قسم الحجوزات الحالية
              bookingCubit.addBooking(
                Booking(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  home: notification.home,
                  startDate: DateTime.now(),
                  endDate: DateTime.now().add(const Duration(days: 3)),
                  totalPrice: notification.home.pricePerDay.toDouble(),
                  status: "current",
                ),
              );

              // إرسال إشعار للمستأجر بأن الحجز تمت الموافقة عليه
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
              notificationCubit.sendNotificationToUser(
                context: context,
                sender: notification.receiver, // المالك
                receiver: notification.sender, // المستأجر
                home: notification.home,
              );

<<<<<<< HEAD
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(t.bookingApproved)),
              );
            },
          ),

=======
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(t.bookingApproved)));
            },
          ),
          const SizedBox(width: 8),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

          // ❌ زر الرفض
          AppActionButton(
            label: t.reject,
            icon: Icons.cancel,
            color: Colors.redAccent,
            onPressed: () {
              notificationCubit.rejectNotification(
                notification,
                walletCubit,
                notification.home.pricePerDay.toDouble(),
                context,
              );

              // إرسال إشعار بالرفض إلى المستأجر
              notificationCubit.sendNotificationToUser(
                context: context,
                sender: notification.receiver,
                receiver: notification.sender,
                home: notification.home,
              );

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(t.bookingRejected)));
            },
          ),
        ],
      );
    }

    // 🟢 أو 🔴 عرض الحالة فقط إن كانت مقبولة أو مرفوضة
    return Text(
      notification.status == "accepted" ? t.bookingApproved : t.bookingRejected,
      style: TextStyle(
        color: notification.status == "accepted"
            ? Colors.green
            : Colors.redAccent,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
