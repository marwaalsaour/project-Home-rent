import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/models/home.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../logic/cubit/profile/booking_cubit.dart';
import '../../widgets/app_widgets.dart';

class HomeDetailsScreen extends StatelessWidget {
  final Home home;
  final Booking? booking; // في حال عرضها من قسم الحجوزات

  const HomeDetailsScreen({super.key, required this.home, this.booking});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final bookingCubit = context.read<BookingCubit>();
    final walletCubit = context.read<WalletCubit>();

    final isBooked = booking != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(home.title),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🏡 صورة
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                home.images.isNotEmpty
                    ? home.images.first
                    : "https://via.placeholder.com/400x200",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // العنوان والوصف
            Text(
              home.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(home.description, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),

            // الموقع والسعر
            Text(
              "${home.city}, ${home.governorate}",
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 6),
            Text(
              "${home.pricePerDay} \$ / ${t.day}",
              style: const TextStyle(color: Colors.green, fontSize: 18),
            ),
            const SizedBox(height: 20),

            // 🔘 الأزرار حسب الحالة
            if (!isBooked)
              AppActionButton(
                label: t.bookNow,
                icon: Icons.calendar_today_rounded,
                color: theme.colorScheme.primary,
                onPressed: () => _showBookingDialog(context, home),
              )
            else ...[
              AppActionButton(
                label: t.cancelBooking,
                icon: Icons.cancel_rounded,
                color: Colors.redAccent,
                onPressed: () =>
                    bookingCubit.cancelBooking(booking!, walletCubit),
              ),
              const SizedBox(height: 10),
              AppActionButton(
                label: t.rateStay,
                icon: Icons.star_rate_rounded,
                color: Colors.amber,
                onPressed: () => _showRatingDialog(context, booking!),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// 📅 نافذة اختيار تاريخ الحجز
  void _showBookingDialog(BuildContext context, Home home) async {
    final t = AppLocalizations.of(context)!;
    final walletCubit = context.read<WalletCubit>();
    final bookingCubit = context.read<BookingCubit>();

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
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now().add(const Duration(days: 1)),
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

                  if (walletCubit.balance >= total) {
                    walletCubit.subtractBalance(total);

                    final newBooking = Booking(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      home: home,
                      startDate: startDate!,
                      endDate: endDate!,
                      totalPrice: total.toDouble(),
                      status: "current",
                    );

                    bookingCubit.addBooking(newBooking);
                    Navigator.pop(context);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "${t.bookingConfirmed} ✅ (${days} ${t.days})",
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(t.insufficientFunds)),
                    );
                  }
                }
              },
              child: Text(t.confirm),
            ),
          ],
        ),
      ),
    );
  }

  void _showRatingDialog(BuildContext context, Booking booking) {
    final t = AppLocalizations.of(context)!;
    double rating = 3;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.rateStay),
        content: StatefulBuilder(
          builder: (context, setState) => Slider(
            value: rating,
            min: 1,
            max: 5,
            divisions: 4,
            label: rating.toString(),
            onChanged: (val) => setState(() => rating = val),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.cancel),
          ),
          TextButton(
            onPressed: () {
              context.read<BookingCubit>().rateBooking(booking, rating);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${t.thanksRating} $rating ⭐")),
              );
            },
            child: Text(t.submit),
          ),
        ],
      ),
    );
  }
}
