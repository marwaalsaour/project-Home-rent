import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/models/home.dart';
import '../../../data/models/user_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/Wallet/wallet_cubit.dart';
<<<<<<< HEAD
import '../../../logic/cubit/profile/booking_cubit.dart';
import '../../../logic/cubit/profile/booking_state.dart';
=======
import '../../../logic/cubit/notifications/notifications_cubit.dart';
import '../../../logic/cubit/profile/booking_cubit.dart';
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
import '../../widgets/app_widgets.dart';

class HomeDetailsScreen extends StatefulWidget {
  final Home home;
<<<<<<< HEAD
  final Booking? booking;

  const HomeDetailsScreen({
    super.key,
    required this.home,
    this.booking,
  });
=======
  final Booking? booking; // في حال عرضها من قسم الحجوزات

  const HomeDetailsScreen({super.key, required this.home, this.booking});
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

  @override
  State<HomeDetailsScreen> createState() => _HomeDetailsScreenState();
}

class _HomeDetailsScreenState extends State<HomeDetailsScreen> {
  Booking? currentBooking;
<<<<<<< HEAD
  int _selectedImageIndex = 0;
=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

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
<<<<<<< HEAD

    final UserModel? owner = widget.home.owner;
    final isBooked = currentBooking != null;
=======
    final notificationCubit = context.read<NotificationCubit>();

    final isBooked = currentBooking != null;
    final UserModel owner = widget.home.owner;
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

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
<<<<<<< HEAD
            // 🖼 الصور
=======
            // 🏡 صورة المنزل
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.home.images.isNotEmpty
<<<<<<< HEAD
                    ? widget.home.images[_selectedImageIndex]
                    : "https://via.placeholder.com/400x200",
                height: 240,
=======
                    ? widget.home.images.first
                    : "https://via.placeholder.com/400x200",
                height: 220,
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
<<<<<<< HEAD
            if (widget.home.images.length > 1) ...[
              const SizedBox(height: 10),
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.home.images.length,
                  itemBuilder: (context, i) {
                    final img = widget.home.images[i];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedImageIndex = i),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _selectedImageIndex == i
                                ? theme.colorScheme.primary
                                : Colors.transparent,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            img,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
            const SizedBox(height: 16),

            // 🏠 تفاصيل الشقة
            Text(widget.home.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold, color: Colors.black)),
=======
            const SizedBox(height: 16),

            // العنوان والوصف
            Text(
              widget.home.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
            const SizedBox(height: 8),
            Text(widget.home.description, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 16),

<<<<<<< HEAD
=======
            // الموقع والسعر
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${widget.home.city}, ${widget.home.governorate}",
                  style: theme.textTheme.bodyLarge,
                ),
                Text(
<<<<<<< HEAD
                  "${widget.home.pricePerDay} / ${t.day}",
=======
                  "${widget.home.pricePerDay} \$ / ${t.day}",
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                  style: const TextStyle(color: Colors.green, fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 20),

<<<<<<< HEAD
            // 👤 المالك
            if (owner != null)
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
                        owner.imageUrl?.isNotEmpty == true
                            ? owner.imageUrl!
                            : "https://via.placeholder.com/100x100",
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(owner.name,
                          style: theme.textTheme.titleMedium),
                    ),
                    IconButton(
                      icon: const Icon(Icons.phone, color: Colors.blueAccent),
                      onPressed: () =>
                          _showPhoneDialog(context, owner.phone ?? "N/A"),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 24),

            // 🟢 زر الحجز أو الإلغاء والتعديل
            BlocListener<BookingCubit, BookingState>(
              listener: (context, state) {
                if (state is BookingLoaded) {
                  setState(() {
                    currentBooking = state.bookings.firstWhere(
                          (b) => b.home?.id == widget.home.id,
                      orElse: () => currentBooking ??
                          Booking(
                            id: '',
                            home: widget.home,
                            startDate: DateTime.now(),
                            endDate: DateTime.now(),
                            totalPrice: 0,
                            status: 'none',
                          ),
                    );
                  });
                }
              },
              child: !isBooked
                  ? AppActionButton(
                label: t.bookNow,
                icon: Icons.calendar_today_rounded,
                color: theme.colorScheme.primary,
                onPressed: () =>
                    _showBookingDialog(context, widget.home),
              )
                  : Row(
                children: [
                  // ✏️ زر تعديل الحجز
                  Expanded(
                    child: AppActionButton(
                      label: t.editBooking,
                      icon: Icons.edit_calendar_rounded,
                      color: Colors.amber.shade700,
                      onPressed: () =>
                          _showEditBookingDialog(context, widget.home),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // ❌ زر إلغاء الحجز
                  Expanded(
                    child: AppActionButton(
                      label: t.cancelBooking,
                      icon: Icons.cancel_rounded,
                      color: Colors.redAccent,
                      onPressed: () => _confirmCancelDialog(
                        context,
                        bookingCubit,
                        walletCubit,
                      ),
                    ),
=======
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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                  ),
                ],
              ),
            ),
<<<<<<< HEAD
=======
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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
  // 📞 نافذة رقم المالك
=======
  // 📞 نافذة الاتصال بالمالك
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  void _showPhoneDialog(BuildContext context, String phone) {
    final t = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.contactOwner),
        content: Text("${t.phoneNumber}: $phone"),
        actions: [
<<<<<<< HEAD
          TextButton(onPressed: () => Navigator.pop(context), child: Text(t.ok)),
=======
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.ok),
          ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
        ],
      ),
    );
  }

<<<<<<< HEAD
  // 🟩 نافذة الحجز الأصلية
  void _showBookingDialog(BuildContext context, Home home) async {
    final t = AppLocalizations.of(context)!;
=======
  // 📅 نافذة اختيار التاريخ
  void _showBookingDialog(BuildContext context, Home home) async {
    final t = AppLocalizations.of(context)!;

>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
                title: Text(startDate == null
                    ? t.startDate
                    : "${t.from} ${startDate!.toLocal()}".split(' ')[0]),
=======
                title: Text(
                  startDate == null
                      ? t.startDate
                      : "${t.from} ${startDate!.toLocal()}".split(' ')[0],
                ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
                title: Text(endDate == null
                    ? t.endDate
                    : "${t.to} ${endDate!.toLocal()}".split(' ')[0]),
=======
                title: Text(
                  endDate == null
                      ? t.endDate
                      : "${t.to} ${endDate!.toLocal()}".split(' ')[0],
                ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                trailing: const Icon(Icons.date_range),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: startDate ?? DateTime.now(),
                    lastDate: DateTime(2030),
<<<<<<< HEAD
                    initialDate:
                    (startDate ?? DateTime.now()).add(const Duration(days: 1)),
=======
                    initialDate: (startDate ?? DateTime.now()).add(
                      const Duration(days: 1),
                    ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                  );
                  if (picked != null) setState(() => endDate = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
<<<<<<< HEAD
                onPressed: () => Navigator.pop(context), child: Text(t.cancel)),
=======
              onPressed: () => Navigator.pop(context),
              child: Text(t.cancel),
            ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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

<<<<<<< HEAD
  /// 💰 نافذة تأكيد المبلغ الكلي للحجز الجديد
  void _showTotalDialog(
      BuildContext context,
      Home home,
      DateTime start,
      DateTime end,
      double total,
      ) async {
    final t = AppLocalizations.of(context)!;
    final walletCubit = context.read<WalletCubit>();
    final bookingCubit = context.read<BookingCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
=======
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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
        title: Text(t.totalPrice),
        content: Text(
          "${t.totalPrice}: $total \$\n${t.days}: ${end.difference(start).inDays}",
        ),
        actions: [
          TextButton(
<<<<<<< HEAD
            onPressed: () => Navigator.pop(dialogContext),
=======
            onPressed: () => Navigator.pop(context),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
            child: Text(t.cancel),
          ),
          TextButton(
            child: Text(t.confirm),
<<<<<<< HEAD
            onPressed: () async {
              Navigator.pop(dialogContext);

              // التحقق من الرصيد قبل الحجز
              if (walletCubit.balance < total) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(t.insufficientFunds)),
                );
                return;
              }

              // إنشاء الحجز عبر BookingCubit
              await bookingCubit.createBooking(
                home: home,
                startDate: start,
                endDate: end,
                totalPrice: total,
                walletCubit: walletCubit,
              );

              final state = bookingCubit.state;
              if (state is BookingError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
                return;
              }

              // تحديث الحالة المحلية
              setState(() {
                currentBooking = Booking(
=======
            onPressed: () {
              if (walletCubit.balance >= total) {
                walletCubit.subtractBalance(total);

                final booking = Booking(
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  home: home,
                  startDate: start,
                  endDate: end,
                  totalPrice: total,
                  status: "current",
                );
<<<<<<< HEAD
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${t.bookingConfirmed} ✅")),
              );
            },
          ),
        ],
      ),
    );
  }


  // 🟨 نافذة تعديل الحجز
  void _showEditBookingDialog(BuildContext context, Home home) async {
    final t = AppLocalizations.of(context)!;
    DateTime? startDate = currentBooking?.startDate;
    DateTime? endDate = currentBooking?.endDate;

    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(t.editBooking),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(startDate == null
                    ? t.startDate
                    : "${t.from} ${startDate!.toLocal()}".split(' ')[0]),
                trailing: const Icon(Icons.date_range),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                    initialDate: startDate ?? DateTime.now(),
                  );
                  if (picked != null) setState(() => startDate = picked);
                },
              ),
              ListTile(
                title: Text(endDate == null
                    ? t.endDate
                    : "${t.to} ${endDate!.toLocal()}".split(' ')[0]),
                trailing: const Icon(Icons.date_range),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: startDate ?? DateTime.now(),
                    lastDate: DateTime(2030),
                    initialDate:
                    (startDate ?? DateTime.now()).add(const Duration(days: 1)),
                  );
                  if (picked != null) setState(() => endDate = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context), child: Text(t.cancel)),
            TextButton(
              onPressed: () {
                if (startDate != null && endDate != null) {
                  final days = endDate!.difference(startDate!).inDays;
                  final total = days * home.pricePerDay;
                  Navigator.pop(context);
                  _showUpdateBookingTotalDialog(
                      context, home, startDate!, endDate!, total);
                }
              },
              child: Text(t.confirm),
            ),
          ],
        ),
      ),
    );
  }

  // 🟦 نافذة تأكيد تعديل الحجز
  void _showUpdateBookingTotalDialog(
      BuildContext context, Home home, DateTime start, DateTime end, double total) async {
    final t = AppLocalizations.of(context)!;
    final bookingCubit = context.read<BookingCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t.updateBooking),
        content: Text(
          "${t.totalPrice}: $total \$\n${t.days}: ${end.difference(start).inDays}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(t.cancel),
          ),
          TextButton(
            child: Text(t.confirm),
            onPressed: () async {
              Navigator.pop(dialogContext);

              setState(() {
                currentBooking = Booking(
                  id: currentBooking!.id,
                  home: home,
                  startDate: start,
                  endDate: end,
                  totalPrice: total,
                  status: "current",
                );
              });

              bookingCubit.emit(BookingLoaded([currentBooking!]));

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${t.bookingUpdated} ✅")),
              );
            },
          ),
        ],
      ),
    );
  }

  // ❌ تأكيد الإلغاء
  void _confirmCancelDialog(
      BuildContext context, BookingCubit bookingCubit, WalletCubit walletCubit) {
    final t = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.cancelBooking),
        content: Text(t.confirmCancelBooking),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(t.no)),
          TextButton(
            onPressed: () {
              if (currentBooking != null) {
                bookingCubit.cancelBooking(currentBooking!, walletCubit);
                setState(() => currentBooking = null);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(t.bookingCancelled)),
                );
              }
            },
            child: Text(t.yes, style: const TextStyle(color: Colors.redAccent)),
=======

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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
          ),
        ],
      ),
    );
  }
}
