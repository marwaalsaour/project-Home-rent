import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/booking_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../../logic/cubit/profile/booking_cubit.dart';
import '../../../../logic/cubit/profile/booking_state.dart';
import '../../../widgets/app_widgets.dart';
<<<<<<< HEAD
import '../../home/apartment_details.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<BookingCubit>().loadBookings();
  }

  @override
=======
import '../../../widgets/home_card.dart';
import '../../home/apartment_details.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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

<<<<<<< HEAD
=======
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

>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
            if (state is BookingError) {
              return Center(
                child: Text(
                  state.message,
<<<<<<< HEAD
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: theme.colorScheme.error,
                    fontWeight: FontWeight.bold,
                  ),
=======
                  style: TextStyle(color: theme.colorScheme.error),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                ),
              );
            }

<<<<<<< HEAD
            if (state is BookingLoaded) {
              final current = state.bookings
                  .where((b) => b.status == "current" || b.status == "pending")
                  .toList();
              final past =
              state.bookings.where((b) => b.status == "past").toList();
              final cancelled =
              state.bookings.where((b) => b.status == "cancelled").toList();

              return TabBarView(
                children: [
                  _buildBookingList(context, current, t, theme, "current"),
                  _buildBookingList(context, past, t, theme, "past"),
                  _buildBookingList(context, cancelled, t, theme, "cancelled"),
                ],
              );
            }

=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
            return Center(child: Text(t.noBookingsFound));
          },
        ),
      ),
    );
  }

  Widget _buildBookingList(
<<<<<<< HEAD
      BuildContext context,
      List<Booking> bookings,
      AppLocalizations t,
      ThemeData theme,
      String type,
      ) {
=======
    BuildContext context,
    List<Booking> bookings,
    AppLocalizations t,
    ThemeData theme, {
    bool isPast = false,
  }) {
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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

<<<<<<< HEAD
        Color statusColor;
        String statusText;

        switch (booking.status) {
          case "current":
          case "pending":
            statusColor = Colors.green;
            statusText = t.currentBooking;
            break;
          case "past":
            statusColor = Colors.blueGrey;
            statusText = t.pastBooking;
            break;
          case "cancelled":
            statusColor = Colors.red;
            statusText = t.cancelledBooking;
            break;
          default:
            statusColor = Colors.grey;
            statusText = booking.status;
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: () {
              if (booking.home != null) {
=======
        return Column(
          children: [
            GestureDetector(
              onTap: () {
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeDetailsScreen(
<<<<<<< HEAD
                      home: booking.home!,
                      booking: booking,
                    ),
                  ),
                ).then((_) {
                  context.read<BookingCubit>().refreshBookings();
                });
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (booking.home != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        booking.home!.images.isNotEmpty
                            ? booking.home!.images.first
                            : "https://via.placeholder.com/300x180",
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        booking.home?.title ?? t.apartment,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 10),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          statusText,
                          style: TextStyle(color: statusColor, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                      "${t.from}: ${booking.startDate.toLocal().toString().split(' ')[0]}"),
                  Text(
                      "${t.to}: ${booking.endDate.toLocal().toString().split(' ')[0]}"),
                  const SizedBox(height: 6),
                  Text(
                    "${t.totalPrice}: ${booking.totalPrice.toStringAsFixed(2)} \$",
                    style: const TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 12),

                  // 🔘 الأزرار
                  if (type == "current") ...[
                    AppActionButton(
                      label: t.cancelBooking,
                      icon: Icons.cancel,
                      color: Colors.redAccent,
                      onPressed: () => _showCancelDialog(
                        context,
                        booking,
                        t,
                        wallet,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppActionButton(
                      label: "${t.rateStay} ⭐",
                      icon: Icons.star_rate_rounded,
                      color: Colors.amber,
                      onPressed: () =>
                          _showStarRatingDialog(context, booking, t),
                    ),
                  ] else if (type == "past")
                    AppActionButton(
                      label: "${t.rateStay} ⭐",
                      icon: Icons.star_rate_rounded,
                      color: Colors.amber,
                      onPressed: () =>
                          _showStarRatingDialog(context, booking, t),
                    ),
                ],
              ),
            ),
          ),
=======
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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
        );
      },
    );
  }

  void _showCancelDialog(
<<<<<<< HEAD
      BuildContext context,
      Booking booking,
      AppLocalizations t,
      WalletCubit wallet,
      ) {
=======
    BuildContext context,
    Booking booking,
    AppLocalizations t,
    WalletCubit wallet,
  ) {
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${t.bookingCancelled} 💰")),
              );
              context.read<BookingCubit>().loadBookings();
            },
            child: Text(
              t.yes,
              style: const TextStyle(color: Colors.redAccent),
            ),
=======

              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(t.bookingCancelled)));
            },
            child: Text(t.yes, style: const TextStyle(color: Colors.redAccent)),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
          ),
        ],
      ),
    );
  }

<<<<<<< HEAD
  void _showStarRatingDialog(
      BuildContext context, Booking booking, AppLocalizations t) {
    double rating = 0.0;

=======
  void _showRatingDialog(BuildContext context, AppLocalizations t) {
    double rating = 3.0;
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.rateStay),
<<<<<<< HEAD
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(t.rateExperience),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final starIndex = index + 1;
                    return IconButton(
                      icon: Icon(
                        Icons.star,
                        color:
                        rating >= starIndex ? Colors.amber : Colors.grey,
                        size: 36,
                      ),
                      onPressed: () {
                        setState(() {
                          rating = starIndex.toDouble();
                        });
                      },
                    );
                  }),
                ),
              ],
            );
          },
=======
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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
                SnackBar(
                    content: Text("${t.thanksRating} ${rating.toString()} ⭐")),
=======
                SnackBar(content: Text("${t.thanksRating} $rating ⭐")),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
              );
            },
            child: Text(t.submit),
          ),
        ],
      ),
    );
  }
}
