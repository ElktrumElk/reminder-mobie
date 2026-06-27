import 'package:flutter/material.dart';

final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(false);

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: isDarkMode,
      builder: (context, _) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Settings',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Icon(Icons.dark_mode),
                  const SizedBox(width: 16),
                  const Text(
                    'Dark Mode',
                    style: TextStyle(fontSize: 16),
                  ),
                  const Spacer(),
                  Switch(
                    value: isDarkMode.value,
                    onChanged: (value) {
                      isDarkMode.value = value;
                    },
                    activeTrackColor: Colors.deepOrange,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (_) => const SettingsSheet(),
    );
  }
}
