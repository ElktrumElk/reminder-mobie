
import 'package:flutter/material.dart';
import 'package:reminder/components/settings/settings_sheet.dart';
import 'package:reminder/pages/mainPage/main_page.dart';
import 'package:reminder/components/floatingAddButton/floating_add_button.dart';

class Frame extends StatelessWidget {
  final VoidCallback onAddPressed;

  const Frame({super.key, required this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Row(
            children: [
              Icon(Icons.timelapse_rounded, color: Colors.deepOrange),
              SizedBox(width: 10),
              Text('Reminder', style: TextStyle(color: Colors.deepOrange))
            ],
          ),
          actions: [
            IconButton(onPressed: () => SettingsSheet.show(context), icon: Icon(Icons.settings))
          ],
        ),
        body: MainPage(),
        floatingActionButton: FloatingAddButton(onPressed: onAddPressed));
  }
}