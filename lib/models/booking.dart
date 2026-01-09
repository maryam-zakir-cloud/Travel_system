// lib/models/booking.dart
class Booking {
  final int? id;
  final String destination;
  final String name;
  final String phone;
  final int people;
  final String transport;
  final String payment;
  final String date;
  final String time;

  Booking({
    this.id,
    required this.destination,
    required this.name,
    required this.phone,
    required this.people,
    required this.transport,
    required this.payment,
    required this.date,
    required this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'destination': destination,
      'name': name,
      'phone': phone,
      'people': people,
      'transport': transport,
      'payment': payment,
      'date': date,
      'time': time,
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'] != null ? int.tryParse(map['id'].toString()) : null,
      destination: map['destination']?.toString() ?? 'Unknown',
      name: map['name']?.toString() ?? 'Unknown',
      phone: map['phone']?.toString() ?? 'N/A',
      people: map['people'] != null ? int.tryParse(map['people'].toString()) ?? 0 : 0,
      transport: map['transport']?.toString() ?? 'N/A',
      payment: map['payment']?.toString() ?? 'Pending',
      date: map['date']?.toString() ?? 'Unknown',
      time: map['time']?.toString() ?? 'Not Set',
    );
  }
}
