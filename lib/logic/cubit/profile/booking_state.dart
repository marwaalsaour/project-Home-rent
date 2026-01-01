import '../../../data/models/booking_model.dart';

abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingLoaded extends BookingState {
  final List<Booking> bookings;
  BookingLoaded(this.bookings);
}

class BookingUpdated extends BookingState {
  final List<Booking> bookings;
  BookingUpdated(this.bookings);
}

class BookingError extends BookingState {
  final String message;
  BookingError(this.message);
}
