
import 'package:flutter/material.dart';
import 'package:reminder/components/settings/settings_sheet.dart';
import 'package:reminder/pages/mainPage/main_page.dart';
import 'package:reminder/components/floatingAddButton/floating_add_button.dart';

class Frame extends StatelessWidget {
  final VoidCallback onAddPressed;

  const Frame({super.key, required this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        backgroundColor: theme.colorScheme.surface,
        appBar: AppBar(
          title: Row(
            children: [
              Icon(Icons.timelapse_rounded, color: theme.colorScheme.primary),
              SizedBox(width: 10),
              Text(
                'Reminder',
                style: TextStyle(color: theme.colorScheme.primary),
              )
            ],
          ),
          actions: [
            IconButton(
              onPressed: () => SettingsSheet.show(context),
              icon: Icon(Icons.settings),
            )
          ],
        ),
        body: MainPage(),
        floatingActionButton: FloatingAddButton(onPressed: onAddPressed));
  }
}
