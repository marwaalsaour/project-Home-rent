import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../logic/cubit/profile/booking_cubit.dart';
import '../../../../logic/cubit/profile/booking_state.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../widgets/app_widgets.dart';

class PendingRequestsScreen extends StatelessWidget {
  const PendingRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.pendingRequests),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<BookingCubit, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BookingError) {
            return Center(child: Text(state.message));
          }

          if (state is BookingLoaded) {
            final pending = state.bookings
                .where((b) => b.status == "pending")
                .toList();

            if (pending.isEmpty) {
              return Center(child: Text(t.noPendingRequests));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pending.length,
              itemBuilder: (context, i) {
                final booking = pending[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.home?.title ?? t.apartment,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text("${t.from}: ${booking.startDate.toLocal().toString().split(' ')[0]}"),
                        Text("${t.to}: ${booking.endDate.toLocal().toString().split(' ')[0]}"),
                        const SizedBox(height: 8),
                        Text("${t.user}: ${booking.user?.name ?? "??"}"),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            AppActionButton(
                              label: t.approve,
                              icon: Icons.check,
                              color: Colors.green,
                              onPressed: () {
                                context
                                    .read<BookingCubit>()
                                    .approveBooking(int.parse(booking.id));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(t.bookingApproved)),
                                );
                              },
                            ),
                            AppActionButton(
                              label: t.reject,
                              icon: Icons.close,
                              color: Colors.redAccent,
                              onPressed: () {
                                context
                                    .read<BookingCubit>()
                                    .rejectBooking(int.parse(booking.id));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(t.bookingRejected)),
                                );
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
