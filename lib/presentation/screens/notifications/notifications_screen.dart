import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../logic/cubit/profile/booking_cubit.dart';
import '../../../logic/cubit/profile/booking_state.dart';
import '../../widgets/home_card.dart';
import '../../widgets/app_widgets.dart';

class OwnerNotificationsScreen extends StatelessWidget {
  const OwnerNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        title: Text(
          t.notifications,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<BookingCubit, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BookingLoaded) {
            final pending = state.bookings
                .where((b) => b.status == 'pendingOwner')
                .toList();

            if (pending.isEmpty) {
              return Center(
                child: Text(
                  t.noNotifications,
                  style: TextStyle(fontSize: 16, color: theme.hintColor),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pending.length,
              itemBuilder: (context, i) {
                final booking = pending[i];
                final wallet = context.read<WalletCubit>();

                return Card(
                  elevation: 4,
                  color: theme.cardColor,
                  margin: const EdgeInsets.only(bottom: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        // 🏠 عرض تفاصيل المنزل
                        HomeCard(home: booking.home),
                        const SizedBox(height: 10),

                        // 💵 معلومات الحجز
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${t.price}: ${booking.totalPrice} \$",
                              style: TextStyle(
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "${t.from}: ${booking.from.toString().split(' ')[0]}",
                              style: TextStyle(color: theme.hintColor),
                            ),
                            Text(
                              "${t.to}: ${booking.to.toString().split(' ')[0]}",
                              style: TextStyle(color: theme.hintColor),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // 🟢🟥 أزرار الموافقة والرفض
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            AppPrimaryButton(
                              label: t.accept,
                              color: Colors.green,
                              icon: Icons.check_circle_outline,
                              onPressed: () {
                                context.read<BookingCubit>().approveBooking(
                                  booking.id,
                                );

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(t.bookingApproved),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              },
                            ),
                            PrimaryButton(
                              text: t.reject,
                              color: Colors.redAccent,
                              icon: Icons.cancel_outlined,
                              onPressed: () {
                                // عند الرفض: إلغاء الحجز + استرجاع المال
                                context.read<BookingCubit>().cancelBooking(
                                  booking.id,
                                );
                                wallet.addFunds(booking.totalPrice);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(t.bookingRejected),
                                    backgroundColor: Colors.redAccent,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          if (state is BookingError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(color: Colors.redAccent),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
