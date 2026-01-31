import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/booking_model.dart';
<<<<<<< HEAD
import '../../../data/models/home.dart';
import '../../../data/repository/booking_repository_impl.dart';
=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
import '../Wallet/wallet_cubit.dart';
import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
<<<<<<< HEAD
  final BookingRepositoryImpl repository;

  BookingCubit(this.repository) : super(BookingInitial());

  final List<Booking> bookings = [];

  Future<void> loadBookings() async {
    emit(BookingLoading());
    try {
      final data = await repository.getUserBookings();
      bookings
        ..clear()
        ..addAll(data);

      _updateExpiredBookings();

      emit(BookingLoaded(List.from(bookings)));
    } catch (e) {
      if (e.toString().contains("401")) {
        emit(BookingError("انتهت صلاحية الجلسة، يرجى تسجيل الدخول مجددًا"));
      } else {
        emit(BookingError("فشل تحميل الحجوزات: $e"));
      }
    }
  }

  Future<void> approveBooking(int bookingId) async {
    emit(BookingLoading());
    try {
      final response = await repository.approveBooking(bookingId);
      if (response['success'] == true) {
        final index = bookings.indexWhere((b) => int.parse(b.id) == bookingId);
        if (index != -1) {
          bookings[index].status = "accepted";
        }
        emit(BookingLoaded(List.from(bookings)));
      } else {
        emit(BookingError(response['message'] ?? "فشل الموافقة على الحجز"));
      }
    } catch (e) {
      emit(BookingError("حدث خطأ أثناء الموافقة: $e"));
    }
  }

  Future<void> rejectBooking(int bookingId) async {
    emit(BookingLoading());
    try {
      final response = await repository.rejectBooking(bookingId);
      if (response['success'] == true) {
        final index = bookings.indexWhere((b) => int.parse(b.id) == bookingId);
        if (index != -1) {
          bookings[index].status = "rejected";
        }
        emit(BookingLoaded(List.from(bookings)));
      } else {
        emit(BookingError(response['message'] ?? "فشل رفض الحجز"));
      }
    } catch (e) {
      emit(BookingError("حدث خطأ أثناء الرفض: $e"));
    }
  }


  Future<void> createBooking({
    required Home home,
    required DateTime startDate,
    required DateTime endDate,
    required double totalPrice,
    required WalletCubit walletCubit,
  }) async {
    emit(BookingLoading());
    try {
      final response = await repository.createBooking(
        apartmentId: home.id!,
        startDate: startDate,
        endDate: endDate,
      );

      // 🔴 التحقق من وجود خطأ في الرسالة
      if (response['message'] != null &&
          response['message'].toString().contains('محجوزة')) {
        emit(BookingError(response['message']));
        return;
      }

      // 🟢 في حال تمت العملية بنجاح
      if (response['success'] == true || response['booking'] != null) {
        walletCubit.subtractBalance(totalPrice);

        // ✅ تحميل الحجوزات الجديدة من السيرفر مباشرة
        await loadBookings();

        emit(BookingLoaded(List.from(bookings)));
      } else {
        emit(BookingError(response['message'] ?? "فشل إنشاء الحجز"));
      }
    } catch (e) {
      emit(BookingError("حدث خطأ أثناء إنشاء الحجز: $e"));
    }
  }


  Future<void> cancelBooking(Booking booking, WalletCubit walletCubit) async {
    try {
      final response = await repository.cancelBooking(int.parse(booking.id));
      if (response['success'] == true) {
        booking.status = "cancelled";
        walletCubit.addFunds(booking.totalPrice);
        emit(BookingLoaded(List.from(bookings)));
      } else {
        emit(BookingError(response['message'] ?? "فشل إلغاء الحجز"));
      }
    } catch (e) {
      emit(BookingError("حدث خطأ أثناء إلغاء الحجز: $e"));
    }
  }

  Future<void> rateBooking(int bookingId, double rating) async {
    try {
      final response =
      await repository.rateBooking(bookingId: bookingId, rating: rating);
      if (response['success'] == true) {
        emit(BookingLoaded(List.from(bookings)));
      } else {
        emit(BookingError(response['message'] ?? "فشل إرسال التقييم"));
      }
    } catch (e) {
      emit(BookingError("حدث خطأ أثناء إرسال التقييم: $e"));
    }
  }

  void _updateExpiredBookings() {
    final now = DateTime.now();
    bool updated = false;

    for (var b in bookings) {
      // ✅ تأكد أن التاريخ فعلاً من نوع DateTime
      if (b.status == "current" && b.endDate.isBefore(now)) {
        b.status = "past";
        updated = true;
      }
    }

    if (updated) {
      emit(BookingLoaded(List.from(bookings)));
    }
  }

  void refreshBookings() {
    _updateExpiredBookings();
    emit(BookingLoaded(List.from(bookings)));
  }
=======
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
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
