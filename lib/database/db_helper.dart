import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/booking.dart';

class DBHelper {
  DBHelper._privateConstructor();
  static final DBHelper instance = DBHelper._privateConstructor();

  final SupabaseClient supabase = Supabase.instance.client;

  // ================= INSERT BOOKING =================
  Future<void> insertBooking(Booking booking) async {
    try {
      await supabase.from('bookings').insert({
        'destination': booking.destination,
        'name': booking.name,
        'phone': booking.phone,
        'people': booking.people,
        'transport': booking.transport,
      });
    } catch (e) {
      throw Exception('Insert booking failed: $e');
    }
  }

  // ================= GET ALL BOOKINGS =================
  Future<List<Booking>> getAllBookings() async {
    try {
      final List<Map<String, dynamic>> data = await supabase
          .from('bookings')
          .select()
          .order('id', ascending: false);

      return data.map((json) => Booking.fromMap(json)).toList();
    } catch (e) {
      throw Exception('Fetch bookings failed: $e');
    }
  }

  // ================= DELETE BOOKING =================
  Future<void> deleteBooking(int id) async {
    try {
      await supabase.from('bookings').delete().eq('id', id);
    } catch (e) {
      throw Exception('Delete booking failed: $e');
    }
  }

  // ================= UPDATE BOOKING =================
  Future<void> updateBooking(Booking booking) async {
    if (booking.id == null) {
      throw Exception('Booking ID is null. Cannot update booking.');
    }

    try {
      await supabase.from('bookings').update({
        'destination': booking.destination,
        'name': booking.name,
        'phone': booking.phone,
        'people': booking.people,
        'transport': booking.transport,
      }).eq('id', booking.id!);
    } catch (e) {
      throw Exception('Update booking failed: $e');
    }
  }
}
