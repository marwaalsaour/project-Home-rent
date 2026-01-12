import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/models/home.dart';
import '../../../data/models/user_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../logic/cubit/notifications/notifications_cubit.dart';
import '../../../logic/cubit/profile/booking_cubit.dart';
import '../../widgets/app_widgets.dart';

class HomeDetailsScreen extends StatefulWidget {
  final Home home;
  final Booking? booking; // في حال عرضها من قسم الحجوزات

  const HomeDetailsScreen({super.key, required this.home, this.booking});

  @override
  State<HomeDetailsScreen> createState() => _HomeDetailsScreenState();
}

class _HomeDetailsScreenState extends State<HomeDetailsScreen> {
  Booking? currentBooking;

  @override
  void initState() {
    super.initState();
    currentBooking = widget.booking;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final bookingCubit = context.read<BookingCubit>();
    final walletCubit = context.read<WalletCubit>();
    final notificationCubit = context.read<NotificationCubit>();

    final isBooked = currentBooking != null;
    final UserModel owner = widget.home.owner;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.home.title),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🏡 صورة المنزل
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.home.images.isNotEmpty
                    ? widget.home.images.first
                    : "https://via.placeholder.com/400x200",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // العنوان والوصف
            Text(
              widget.home.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(widget.home.description, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),

            // الموقع والسعر
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${widget.home.city}, ${widget.home.governorate}",
                  style: theme.textTheme.bodyLarge,
                ),
                Text(
                  "${widget.home.pricePerDay} \$ / ${t.day}",
                  style: const TextStyle(color: Colors.green, fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 🧑‍💼 معلومات المالك (من UserModel)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(
                      owner.imageUrl ?? "https://via.placeholder.com/100x100",
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(owner.name, style: theme.textTheme.titleMedium),
                  ),
                  IconButton(
                    icon: const Icon(Icons.phone, color: Colors.blueAccent),
                    onPressed: () => _showPhoneDialog(context, owner.phone),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 🔘 زر الحجز أو الإلغاء
            if (!isBooked)
              AppActionButton(
                label: t.bookNow,
                icon: Icons.calendar_today_rounded,
                color: theme.colorScheme.primary,
                onPressed: () => _showBookingDialog(context, widget.home),
              )
            else
              AppActionButton(
                label: t.cancelBooking,
                icon: Icons.cancel_rounded,
                color: Colors.redAccent,
                onPressed: () {
                  bookingCubit.cancelBooking(currentBooking!, walletCubit);
                  setState(() => currentBooking = null);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(t.bookingCancelled)));
                },
              ),
          ],
        ),
      ),
    );
  }

  // 📞 نافذة الاتصال بالمالك
  void _showPhoneDialog(BuildContext context, String phone) {
    final t = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.contactOwner),
        content: Text("${t.phoneNumber}: $phone"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.ok),
          ),
        ],
      ),
    );
  }

  // 📅 نافذة اختيار التاريخ
  void _showBookingDialog(BuildContext context, Home home) async {
    final t = AppLocalizations.of(context)!;

    DateTime? startDate;
    DateTime? endDate;

    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(t.selectDates),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  startDate == null
                      ? t.startDate
                      : "${t.from} ${startDate!.toLocal()}".split(' ')[0],
                ),
                trailing: const Icon(Icons.date_range),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now(),
                  );
                  if (picked != null) setState(() => startDate = picked);
                },
              ),
              ListTile(
                title: Text(
                  endDate == null
                      ? t.endDate
                      : "${t.to} ${endDate!.toLocal()}".split(' ')[0],
                ),
                trailing: const Icon(Icons.date_range),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: startDate ?? DateTime.now(),
                    lastDate: DateTime(2030),
                    initialDate: (startDate ?? DateTime.now()).add(
                      const Duration(days: 1),
                    ),
                  );
                  if (picked != null) setState(() => endDate = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(t.cancel),
            ),
            TextButton(
              onPressed: () {
                if (startDate != null && endDate != null) {
                  final days = endDate!.difference(startDate!).inDays;
                  final total = days * home.pricePerDay;
                  Navigator.pop(context);
                  _showTotalDialog(context, home, startDate!, endDate!, total);
                }
              },
              child: Text(t.confirm),
            ),
          ],
        ),
      ),
    );
  }

  // 💰 نافذة عرض السعر الكلي وتأكيد الحجز
  void _showTotalDialog(
    BuildContext context,
    Home home,
    DateTime start,
    DateTime end,
    double total,
  ) {
    final t = AppLocalizations.of(context)!;
    final walletCubit = context.read<WalletCubit>();
    final bookingCubit = context.read<BookingCubit>();
    final notificationCubit = context.read<NotificationCubit>();

    // المستخدم الحالي (محجوز افتراضيًا، يفضل لاحقًا من Cubit المستخدم)
    final currentUser = UserModel(
      name: "Test User",
      phone: "+963999999999",
      imageUrl: "https://via.placeholder.com/150",
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.totalPrice),
        content: Text(
          "${t.totalPrice}: $total \$\n${t.days}: ${end.difference(start).inDays}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.cancel),
          ),
          TextButton(
            child: Text(t.confirm),
            onPressed: () {
              if (walletCubit.balance >= total) {
                walletCubit.subtractBalance(total);

                final booking = Booking(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  home: home,
                  startDate: start,
                  endDate: end,
                  totalPrice: total,
                  status: "current",
                );

                bookingCubit.addBooking(booking);
                setState(() => currentBooking = booking);

                // 🔔 إرسال إشعار للمالك بالحجز الجديد
                notificationCubit.sendNotificationToUser(
                  context: context,
                  sender: currentUser,
                  receiver: home.owner,
                  home: home,
                );

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${t.bookingConfirmed} ✅")),
                );
              } else {
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(t.insufficientFunds)));
              }
            },
          ),
        ],
      ),
    );
  }
}
