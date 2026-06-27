import 'package:flutter/material.dart';
import 'package:reminder/components/card/reminder_card.dart';

class CardData {
  String title;
  IconData icon;
  int value;
  String message;
  Color iconColor;
  Color messageColor;

  CardData({
    required this.title,
    required this.icon,
    required this.value,
    required this.message,
    this.iconColor = Colors.black,
    this.messageColor = Colors.black,
  });
}

class CardLists {
  static List<CardData> statData = [
    CardData(
      title: 'Goals Completed',
      icon: Icons.incomplete_circle,
      value: 0,
      message: '0 Goals Completed',
      iconColor: Colors.green,
      messageColor: Colors.green,
    ),
    CardData(
      title: 'onSet',
      icon: Icons.radio_button_checked,
      value: 0,
      message: '0 active goals',
      iconColor: Colors.orange,
      messageColor: Colors.grey,
    ),
    CardData(
      title: 'Goals Set ',
      icon: Icons.radar,
      value: 0,
      message: '0 Goals set',
      iconColor: Colors.grey,
      messageColor: Colors.grey,
    ),
    CardData(
      title: 'Total Subgoals',
      icon: Icons.circle_outlined,
      value: 0,
      message: '0 Subgoals',
      iconColor: Colors.yellow,
      messageColor: Colors.grey,
    ),
  ];
}


class ReminderStatistics extends StatefulWidget {
  const ReminderStatistics({super.key});


  @override
  State<ReminderStatistics> createState() => _ReminderStatisticsState();
}

class _ReminderStatisticsState extends State<ReminderStatistics> {

  void _updateCardData() {
    final goals = GoalLists.goals;
    int totalGoals = goals.length;
    int onSetCount = goals.where((g) => g.isOnset).length;
    int completedCount = goals.where((g) => g.isCompleted).length;
    int totalSubgoals =
    goals.fold(0, (sum, g) => sum + (g.subgoals?.length ?? 0));

    CardLists.statData[0].value = completedCount;
    CardLists.statData[0].message = '$completedCount Goals Completed';
    CardLists.statData[1].value = onSetCount;
    CardLists.statData[1].message = '$onSetCount active goals';
    CardLists.statData[2].value = totalGoals;
    CardLists.statData[2].message = '$totalGoals Goals set';
    CardLists.statData[3].value = totalSubgoals;
    CardLists.statData[3].message = '$totalSubgoals Subgoals';
  }

  @override
  void initState() {
    super.initState();
    goalUpdateNotifier.addListener(_onStatsChanged);
  }

  @override
  void dispose() {
    goalUpdateNotifier.removeListener(_onStatsChanged);
    super.dispose();
  }

  void _onStatsChanged() {
    setState(() {
      _updateCardData();

    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 130,
        mainAxisSpacing: 5,
        crossAxisSpacing: 5,
        childAspectRatio: .75,
      ),
      itemCount: CardLists.statData.length,
      itemBuilder: (context, index) {
        final itemData = CardLists.statData[index];
        return Card(
          color: theme.colorScheme.surfaceContainerLow,
          elevation: 5,
          borderOnForeground: true,
          child: Padding(
            padding: const EdgeInsetsGeometry.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(itemData.icon, size: 20, color: itemData.iconColor),
                    const SizedBox(width: 10),
                    Text(
                      itemData.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                Center(
                  child: Text(
                    itemData.value.toString(),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: index == 0
                          ? itemData.iconColor
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      itemData.message,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: itemData.messageColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
