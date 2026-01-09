// lib/screens/booking_form.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/db_helper.dart';
import '../models/booking.dart';
import '../widgets/custom_button.dart';

class BookingForm extends StatefulWidget {
  final String? destination;
  const BookingForm({super.key, this.destination});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _formKey = GlobalKey<FormState>();
  String name = '', phone = '';
  int people = 1;
  String transport = 'Car';
  String payment = 'Cash';
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  bool isLoading = false;

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2026),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null) setState(() => selectedTime = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Your Booking"),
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
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Destination
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: ListTile(
                    leading: const Icon(Icons.location_on, color: Color(0xFF00C4B4), size: 40),
                    title: Text(widget.destination!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    subtitle: const Text("Pakistan"),
                  ),
                ),
                const SizedBox(height: 30),

                // Full Name
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    prefixIcon: Icon(Icons.person),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
                  ),
                  validator: (v) => v!.isEmpty ? "Enter your name" : null,
                  onSaved: (v) => name = v!,
                ),
                const SizedBox(height: 16),

                // Phone Number
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Phone Number",
                    prefixIcon: Icon(Icons.phone),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (v) => v!.length >= 10 ? null : "Enter valid phone",
                  onSaved: (v) => phone = v!,
                ),
                const SizedBox(height: 16),

                // Number of People
                Card(
                  child: ListTile(
                    title: const Text("Number of People"),
                    trailing: Text("$people", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
                  decoration: const InputDecoration(
                    labelText: "Transport",
                    prefixIcon: Icon(Icons.directions_car),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
                  ),
                  items: ['Car', 'Bus', 'Flight', 'Train'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setState(() => transport = v!),
                ),
                const SizedBox(height: 16),

                // Payment Method
                DropdownButtonFormField<String>(
                  value: payment,
                  decoration: const InputDecoration(
                    labelText: "Payment Method",
                    prefixIcon: Icon(Icons.payment),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
                  ),
                  items: ['Cash', 'Card', 'JazzCash', 'EasyPaisa'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setState(() => payment = v!),
                ),
                const SizedBox(height: 16),

                // Date Picker
                InkWell(
                  onTap: _selectDate,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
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

                // Time Picker (Travel Time)
                InkWell(
                  onTap: _selectTime,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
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

                // Confirm Button
                CustomButton(
                  text: isLoading ? "Saving Booking..." : "Confirm & Book Now",
                  isLoading: isLoading,
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) return;
                    _formKey.currentState!.save();
                    setState(() => isLoading = true);

                    try {
                      final booking = Booking(
                        destination: widget.destination!,
                        name: name,
                        phone: phone,
                        people: people,
                        transport: transport,
                        payment: payment,
                        date: DateFormat('yyyy-MM-dd').format(selectedDate),
                        time: selectedTime.format(context),
                      );

                      await DBHelper.instance.insertBooking(booking);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Booking Confirmed Successfully!"),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context);
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
                      );
                    } finally {
                      setState(() => isLoading = false);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}