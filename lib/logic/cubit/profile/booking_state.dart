import '../../../data/models/booking_model.dart';

abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingLoaded extends BookingState {
  final List<Booking> bookings;
  BookingLoaded(this.bookings);
}

<<<<<<< HEAD
=======
class BookingUpdated extends BookingState {
  final List<Booking> bookings;
  BookingUpdated(this.bookings);
}

>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
class BookingError extends BookingState {
  final String message;
  BookingError(this.message);
}
