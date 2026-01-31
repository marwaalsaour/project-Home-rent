import '../../core/api/api_service.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl {
  final ApiService _api = ApiService();

  Future<List<Booking>> getUserBookings() async {
    final data = await _api.fetchUserBookings();
    return data.map((e) => Booking.fromJson(e)).toList();
  }
  Future<Map<String, dynamic>> approveBooking(int bookingId) async {
    return await _api.approveBooking(bookingId);
  }

  Future<Map<String, dynamic>> rejectBooking(int bookingId) async {
    return await _api.rejectBooking(bookingId);
  }


  Future<Map<String, dynamic>> createBooking({
    required int apartmentId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return await _api.createBookingRequest(
      apartmentId: apartmentId,
      startDate: startDate,
      endDate: endDate,
    );
  }

  Future<Map<String, dynamic>> cancelBooking(int bookingId) async {
    return await _api.cancelBookingRequest(bookingId);
  }

  Future<Map<String, dynamic>> rateBooking({
    required int bookingId,
    required double rating,
  }) async {
    return await _api.rateBooking(bookingId: bookingId, rating: rating);
  }
}
