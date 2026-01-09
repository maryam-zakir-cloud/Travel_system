import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/db_helper.dart';
import '../models/booking.dart';
import '../widgets/custom_button.dart';

class BookingEditScreen extends StatefulWidget {
  final Booking booking;
  const BookingEditScreen({super.key, required this.booking});

  @override
  State<BookingEditScreen> createState() => _BookingEditScreenState();
}

class _BookingEditScreenState extends State<BookingEditScreen> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late int people;
  late String transport;
  late String payment;
  late DateTime selectedDate;
  late TimeOfDay selectedTime;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.booking.name);
    phoneController = TextEditingController(text: widget.booking.phone);
    people = widget.booking.people;
    transport = widget.booking.transport;
    payment = widget.booking.payment;

    selectedDate = DateTime.parse(widget.booking.date);
    selectedTime = _parseTime(widget.booking.time);
  }

  TimeOfDay _parseTime(String time) {
    final format = DateFormat.jm();
    try {
      final dateTime = format.parse(time);
      return TimeOfDay.fromDateTime(dateTime);
    } catch (e) {
      return TimeOfDay.now();
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2026),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null) setState(() => selectedTime = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Booking"),
        backgroundColor: const Color(0xFF00C4B4),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00C4B4), Colors.white],
            stops: [0.0, 0.3],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Destination
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  leading: const Icon(Icons.location_on, color: Color(0xFF00C4B4), size: 40),
                  title: Text(widget.booking.destination, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  subtitle: const Text("Pakistan"),
                ),
              ),
              const SizedBox(height: 30),

              // Name
              TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name", prefixIcon: Icon(Icons.person))),
              const SizedBox(height: 16),

              // Phone
              TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Phone", prefixIcon: Icon(Icons.phone))),
              const SizedBox(height: 16),

              // People
              Card(
                child: ListTile(
                  title: const Text("Number of People"),
                  trailing: Text(people.toString(), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  subtitle: Slider(
                    value: people.toDouble(),
                    min: 1,
                    max: 10,
                    divisions: 9,
                    activeColor: const Color(0xFF00C4B4),
                    onChanged: (v) => setState(() => people = v.round()),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Transport
              DropdownButtonFormField<String>(
                value: transport,
                decoration: const InputDecoration(labelText: "Transport", prefixIcon: Icon(Icons.directions_car)),
                items: ['Car', 'Bus', 'Flight', 'Train'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => transport = v!),
              ),
              const SizedBox(height: 16),

              // Payment
              DropdownButtonFormField<String>(
                value: payment,
                decoration: const InputDecoration(labelText: "Payment Method", prefixIcon: Icon(Icons.payment)),
                items: ['Cash', 'Card', 'JazzCash', 'EasyPaisa'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => payment = v!),
              ),
              const SizedBox(height: 20),

              // Date Picker
              InkWell(
                onTap: _selectDate,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade300)),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, color: Color(0xFF00C4B4)),
                      const SizedBox(width: 16),
                      Text("Date: ${DateFormat('dd MMM yyyy').format(selectedDate)}", style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Time Picker
              InkWell(
                onTap: _selectTime,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade300)),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, color: Color(0xFF00C4B4)),
                      const SizedBox(width: 16),
                      Text("Travel Time: ${selectedTime.format(context)}", style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Update Button
              CustomButton(
                text: "Update Booking",
                onPressed: () async {
                  final updatedBooking = Booking(
                    id: widget.booking.id,
                    destination: widget.booking.destination,
                    name: nameController.text,
                    phone: phoneController.text,
                    people: people,
                    transport: transport,
                    payment: payment,
                    date: DateFormat('yyyy-MM-dd').format(selectedDate),
                    time: selectedTime.format(context),
                  );

                  await DBHelper.instance.deleteBooking(widget.booking.id!);
                  await DBHelper.instance.insertBooking(updatedBooking);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Booking Updated Successfully!"), backgroundColor: Colors.green),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}