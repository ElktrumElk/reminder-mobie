import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:reminder/components/filterbutton/filter_button.dart';

class Goals {
  String title;
  String description;
  List<String>? subgoals;
  bool isOnset;
  bool isCompleted;
  DateTime? reminderTime;

  Goals({
    required this.title,
    required this.description,
    this.subgoals,
    this.isOnset = false,
    this.isCompleted = false,
    this.reminderTime,
  });
}

class GoalLists {
  static List<Goals> goals = [];
}

final ValueNotifier<int> goalUpdateNotifier = ValueNotifier<int>(0);
final ValueNotifier<List<Goals>> filteredGoals = ValueNotifier<List<Goals>>(
  [...GoalLists.goals].toList(),
);

String _formatTime(DateTime dt) {
  return DateFormat('MMM dd, yyyy  hh:mm a').format(dt);
}

class ReminderCard extends StatefulWidget {
  const ReminderCard({super.key});

  @override
  State<ReminderCard> createState() => _ReminderCardState();
}

class _ReminderCardState extends State<ReminderCard> {
  void _showSubGoals(BuildContext context, Goals goal) {
    final subgoals = goal.subgoals ?? [];
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                goal.title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Subgoals',
                style: TextStyle(
                  fontSize: 16,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              if (subgoals.isEmpty)

                Row(
                  children: [
                    Text(
                      'No subgoals',
                      style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ) 

              else
                ...subgoals.map(
                  (sg) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(
                          Icons.circle_outlined,
                          size: 16,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          sg,
                          style: TextStyle(
                            fontSize: 15,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _updateStats() {
    goalUpdateNotifier.value++;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    List<Goals> goals = filteredGoals.value;

    return goals.isEmpty
        ? SizedBox(
            height: 100,
            child: Center(
              child: Text(
                'No Goals set',
                style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          )
        : ListView.builder(
            itemCount: goals.length,
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            padding: const EdgeInsetsGeometry.all(10),
            itemBuilder: (context, index) {
              Goals items = goals[index];
              return Card(
                color: theme.colorScheme.surfaceContainerLow,
                child: Container(
                  padding: const EdgeInsetsGeometry.symmetric(
                    horizontal: 10,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                items.isOnset = !items.isOnset;
                                filteredGoals.value = applyFilter();
                              });
                              _updateStats();
                            },
                            icon: items.isOnset
                                ? const Icon(Icons.radio_button_checked)
                                : const Icon(Icons.circle_outlined),
                            color: theme.colorScheme.primary,
                            padding: const EdgeInsetsGeometry.all(2),
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                items.title,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight(500),
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),

                              if (items.reminderTime != null)
                                Text(
                                  _formatTime(items.reminderTime!),
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    fontSize: 13,
                                  ),
                                ),
                            ],
                          ),

                          const Spacer(),

                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.edit,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 5),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                GoalLists.goals.remove(items);
                                filteredGoals.value = applyFilter();
                              });
                              _updateStats();
                            },
                            icon: Icon(
                              Icons.delete_forever_outlined,
                              color: theme.colorScheme.error,
                            ),
                          ),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsetsGeometry.symmetric(
                          horizontal: 40,
                          vertical: 10,
                        ),
                        child: Text(
                          items.description,
                          style: TextStyle(color: theme.colorScheme.onSurface),
                        ),
                      ),

                      const SizedBox(height: 10),
                      Row(
                        children: [
                          FilledButton(
                            onPressed: () => _showSubGoals(context, items),
                            style: FilledButton.styleFrom(
                              backgroundColor: theme.colorScheme.primary,
                            ),
                            child: const Text('Sub Goals'),
                          ),
                          const Spacer(),
                          FilledButton(
                            onPressed: () {
                              setState(() {
                                items.isCompleted = !items.isCompleted;
                                filteredGoals.value = applyFilter();
                              });
                              _updateStats();
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: items.isCompleted
                                  ? theme.colorScheme.tertiary
                                  : theme.colorScheme.primary,
                            ),
                            child: Text(
                              items.isCompleted ? 'Completed' : 'Complete',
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
