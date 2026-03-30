import 'package:flutter/material.dart';
import '../models/booking_model.dart';
import '../utils/validators.dart';
import '../widgets/custom_dropdown.dart';

class BookingFormView extends StatefulWidget {
  const BookingFormView({super.key});

  @override
  State<BookingFormView> createState() => _BookingFormViewState();
}

class _BookingFormViewState extends State<BookingFormView> {
  final _formKey = GlobalKey<FormState>();

  BookingModel booking = BookingModel();

  // Danh sách dịch vụ
  final List<String> services = [
    'Cắt tóc',
    'Gội đầu',
    'Massage',
  ];

  // Hàm chọn ngày
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        booking.date = picked;
      });
    }
  }

  // Hàm chọn giờ
  Future<void> pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        booking.time = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form đặt lịch'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// 📅 CHỌN NGÀY
              ListTile(
                title: Text(
                  booking.date == null
                      ? 'Chọn ngày'
                      : 'Ngày: ${booking.date!.toLocal()}'.split(' ')[0],
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: pickDate,
              ),

              /// ⛔ VALIDATE DATE
              if (Validators.validateDate(booking.date) != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    Validators.validateDate(booking.date)!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 10),

              /// ⏰ CHỌN GIỜ
              ListTile(
                title: Text(
                  booking.time == null
                      ? 'Chọn giờ'
                      : 'Giờ: ${booking.time!.format(context)}',
                ),
                trailing: const Icon(Icons.access_time),
                onTap: pickTime,
              ),

              const SizedBox(height: 10),

              /// 📦 DROPDOWN DỊCH VỤ
              CustomDropdown(
                label: 'Chọn dịch vụ',
                value: booking.service,
                items: services,
                onChanged: (value) {
                  setState(() {
                    booking.service = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              /// 🚀 SUBMIT BUTTON
              ElevatedButton(
                onPressed: () {
                  // Validate form
                  if (_formKey.currentState!.validate() &&
                      Validators.validateDate(booking.date) == null) {
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đặt lịch thành công!'),
                      ),
                    );
                  }
                },
                child: const Text('Đặt lịch'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}