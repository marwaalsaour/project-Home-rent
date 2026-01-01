import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/booking_model.dart';
import '../Wallet/wallet_cubit.dart';
import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  BookingCubit() : super(BookingInitial());

  final List<Booking> bookings = [];

  /// إضافة حجز جديد
  void addBooking(Booking booking) {
    bookings.add(booking);
    emit(BookingLoaded(List.from(bookings)));
  }

  /// تحديث الحالات بناءً على التاريخ
  void checkBookingStatus() {
    final now = DateTime.now();
    for (var b in bookings) {
      if (b.status == "current" && b.endDate.isBefore(now)) {
        b.status = "past";
      }
    }
    emit(BookingLoaded(List.from(bookings)));
  }

  /// إلغاء الحجز + استرجاع المبلغ للمحفظة
  void cancelBooking(Booking booking, WalletCubit walletCubit) {
    final index = bookings.indexWhere((b) => b.id == booking.id);
    if (index != -1) {
      bookings[index].status = "cancelled";
      walletCubit.addFunds(bookings[index].totalPrice);
      emit(BookingLoaded(List.from(bookings)));
    }
  }

  /// تقييم الإقامة
  void rateBooking(Booking booking, double rating) {
    final index = bookings.indexWhere((b) => b.id == booking.id);
    if (index != -1) {
      bookings[index].rating = rating;
      emit(BookingLoaded(List.from(bookings)));
    }
  }

  List<Booking> get currentBookings =>
      bookings.where((b) => b.status == "current").toList();

  List<Booking> get pastBookings =>
      bookings.where((b) => b.status == "past").toList();

  List<Booking> get cancelledBookings =>
      bookings.where((b) => b.status == "cancelled").toList();
}
