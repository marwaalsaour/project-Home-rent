import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/booking_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../../logic/cubit/profile/booking_cubit.dart';
import '../../../../logic/cubit/profile/booking_state.dart';
import '../../../widgets/app_widgets.dart';
import '../../../widgets/home_card.dart';
import '../../home/apartment_details.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.primary.withOpacity(0.85),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    t.myBookings,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TabBar(
                    labelColor: Colors.white,
                    indicatorColor: Colors.white,
                    unselectedLabelColor: Colors.white70,
                    tabs: [
                      Tab(text: t.currentBookings),
                      Tab(text: t.pastBookings),
                      Tab(text: t.cancelledBookings),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        body: BlocBuilder<BookingCubit, BookingState>(
          builder: (context, state) {
            if (state is BookingLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is BookingLoaded) {
              final current = state.bookings
                  .where((b) => b.status == "current")
                  .toList();
              final past = state.bookings
                  .where((b) => b.status == "past")
                  .toList();
              final cancelled = state.bookings
                  .where((b) => b.status == "cancelled")
                  .toList();

              return TabBarView(
                children: [
                  _buildBookingList(context, current, t, theme),
                  _buildBookingList(context, past, t, theme, isPast: true),
                  _buildBookingList(context, cancelled, t, theme),
                ],
              );
            }

            if (state is BookingError) {
              return Center(
                child: Text(
                  state.message,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              );
            }

            return Center(child: Text(t.noBookingsFound));
          },
        ),
      ),
    );
  }

  Widget _buildBookingList(
    BuildContext context,
    List<Booking> bookings,
    AppLocalizations t,
    ThemeData theme, {
    bool isPast = false,
  }) {
    if (bookings.isEmpty) {
      return Center(
        child: Text(
          t.noBookingsFound,
          style: TextStyle(color: theme.hintColor),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bookings.length,
      itemBuilder: (context, i) {
        final booking = bookings[i];
        final wallet = context.read<WalletCubit>();

        return Column(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeDetailsScreen(
                      home: booking.home,
                      booking: booking, // تمرير الحجز الحالي
                    ),
                  ),
                );
              },
              child: HomeCard(home: booking.home),
            ),
            const SizedBox(height: 6),
            if (booking.status == "current")
              AppActionButton(
                label: t.cancelBooking,
                icon: Icons.cancel,
                color: Colors.redAccent,
                onPressed: () => _showCancelDialog(context, booking, t, wallet),
              )
            else if (isPast)
              AppActionButton(
                label: t.rateStay,
                icon: Icons.star_rate_rounded,
                color: Colors.amber,
                onPressed: () => _showRatingDialog(context, t),
              ),
            const SizedBox(height: 20),
          ],
        );
      },
    );
  }

  void _showCancelDialog(
    BuildContext context,
    Booking booking,
    AppLocalizations t,
    WalletCubit wallet,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.cancelBooking),
        content: Text(t.confirmCancelBooking),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.no),
          ),
          TextButton(
            onPressed: () {
              context.read<BookingCubit>().cancelBooking(booking, wallet);
              wallet.addFunds(booking.totalPrice);

              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(t.bookingCancelled)));
            },
            child: Text(t.yes, style: const TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  void _showRatingDialog(BuildContext context, AppLocalizations t) {
    double rating = 3.0;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.rateStay),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.rateExperience),
            const SizedBox(height: 10),
            StatefulBuilder(
              builder: (context, setState) {
                return Slider(
                  value: rating,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: rating.toStringAsFixed(1),
                  onChanged: (v) => setState(() => rating = v),
                );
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
