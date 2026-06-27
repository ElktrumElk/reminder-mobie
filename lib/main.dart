import 'package:flutter/material.dart';
import 'package:reminder/components/card/reminder_card.dart';
import 'package:reminder/components/settings/settings_sheet.dart';
import 'package:reminder/pages/addpanel/add_goals_panel.dart';
import 'package:reminder/pages/mainPage/frame.dart';

void main() {
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  bool _isAddPanelVisible = false;

  void _showAddPanel() {
    setState(() {
      _isAddPanelVisible = true;
    });
  }

  void _hideAddPanel() {
    setState(() {
      _isAddPanelVisible = false;
    });
  }

  @override
  void initState() {
    super.initState();
    isDarkMode.addListener(_onDarkModeChanged);
  }

  @override
  void dispose() {
    isDarkMode.removeListener(_onDarkModeChanged);
    super.dispose();
  }

  void _onDarkModeChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reminder',

      themeMode: isDarkMode.value ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
          primary: Colors.deepOrange
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
          surface: Colors.black54,
            primary: Colors.deepOrange[600]

        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
        ),
      ),

      home: Stack(
        children: [
          Frame(onAddPressed: _showAddPanel),
          if (_isAddPanelVisible) AddGoalsPanel(onClose: _hideAddPanel),
        ],
      ),
    );
  }
}
