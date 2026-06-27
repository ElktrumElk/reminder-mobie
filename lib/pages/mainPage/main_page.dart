import 'package:reminder/components/card/reminder_card.dart';
import 'package:reminder/components/filterbutton/filter_button.dart';
import 'package:reminder/components/statistics/reminder_statistics.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsGeometry.all(0),
      child: ListView(
        children: [
          Text(
            'Overview',
            style: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          Container(
            height: 300,
            padding: const EdgeInsetsGeometry.all(10),
            child: const ReminderStatistics(),
          ),

          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 60),
            child: Padding(
              padding: const EdgeInsetsGeometry.all(10),
              child: const FilterButton(),
            ),
          ),

          ListenableBuilder(listenable: filteredGoals, builder: (context, _) {
            return ConstrainedBox(
              constraints: BoxConstraints(maxHeight: 1000),
              child: ReminderCard(),
            );
          })

        ],
      ),
    );
  }
}
