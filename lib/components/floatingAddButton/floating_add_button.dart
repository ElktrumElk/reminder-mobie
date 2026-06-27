import 'package:flutter/material.dart';

class FloatingAddButton extends StatelessWidget {
  final VoidCallback onPressed;

  const FloatingAddButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      label: const Text('Add'),
      icon: const Icon(Icons.add),
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(Colors.deepOrange),
        foregroundColor: WidgetStateProperty.all(Colors.white),
      ),
    );
  }
}