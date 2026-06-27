import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

final ValueNotifier<DateTime?> reminderTimeNotifier = ValueNotifier<DateTime?>(null);

class RemindMe extends StatefulWidget {
  const RemindMe({super.key});

  @override
  State<RemindMe> createState() => _RemindMeState();
}

class _RemindMeState extends State<RemindMe> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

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
    final theme = Theme.of(context);
    final String dateButtonText = _selectedDate == null
        ? 'Select Date'
        : DateFormat('MMM dd, yyyy').format(_selectedDate!);

    final String timeButtonText = _selectedTime == null
        ? 'Select Time'
        : _selectedTime!.format(context);

    return Column(
      children: [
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
                backgroundColor: _selectedDate == null
                    ? theme.colorScheme.onSurfaceVariant
                    : theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            const Icon(Icons.access_time),
            const SizedBox(width: 10),
            const Text('Time'),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => _selectTime(context),
              icon: const Icon(Icons.timer, size: 18),
              label: Text(timeButtonText),
              style: FilledButton.styleFrom(
                backgroundColor: _selectedTime == null
                    ? theme.colorScheme.onSurfaceVariant
                    : theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
