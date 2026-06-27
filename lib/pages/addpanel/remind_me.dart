import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

final ValueNotifier<DateTime?> reminderTimeNotifier = ValueNotifier<DateTime?>(null);

class RemindMe extends StatefulWidget {
  const RemindMe({super.key});

  @override
  State<RemindMe> createState() => _RemindMeState();
}

class _RemindMeState extends State<RemindMe> {
  // 1. Separate state variables for Date and Time
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // 2. The async date picking function
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        _updateReminderTime();
      });
    }
  }

  // 3. The async time picking function
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        _selectedTime = pickedTime;
        _updateReminderTime();
      });
    }
  }

  void _updateReminderTime() {
    if (_selectedDate != null && _selectedTime != null) {
      reminderTimeNotifier.value = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );
    } else {
      reminderTimeNotifier.value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    // 4. Compute dynamic label text for the date button
    final String dateButtonText = _selectedDate == null
        ? 'Select Date'
        : DateFormat('MMM dd, yyyy').format(_selectedDate!);

    // 5. Compute dynamic label text for the time button
    final String timeButtonText = _selectedTime == null
        ? 'Select Time'
        : _selectedTime!.format(context); // Native helper formats to "05:40 PM" automatically

    return Column(
      children: [
        // Date Selection Row
        Row(
          children: [
            const Icon(Icons.timelapse),
            const SizedBox(width: 10),
            const Text('Remember me'),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => _selectDate(context),
              icon: const Icon(Icons.calendar_today, size: 18),
              label: Text(dateButtonText),
              style: FilledButton.styleFrom(
                backgroundColor: _selectedDate == null ? Colors.grey : Colors.deepOrange,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10), // Small spacing block between the two rows

        // Time Selection Row
        Row(
          children: [
            const Icon(Icons.access_time), // Swapped out icon to fit a clock theme
            const SizedBox(width: 10),
            const Text('Time'),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => _selectTime(context), // Triggers time selection function
              icon: const Icon(Icons.timer, size: 18),
              label: Text(timeButtonText), // Dynamically displays the chosen time string
              style: FilledButton.styleFrom(
                backgroundColor: _selectedTime == null ? Colors.grey : Colors.deepOrange,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
