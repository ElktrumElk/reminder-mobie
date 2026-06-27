import 'package:flutter/material.dart';
import 'package:reminder/components/card/reminder_card.dart';
import 'package:reminder/components/filterbutton/filter_button.dart';
import 'package:reminder/pages/addpanel/add_sub_goals.dart';
import 'package:reminder/pages/addpanel/goals_input.dart';
import 'package:reminder/pages/addpanel/remind_me.dart';
import 'package:reminder/pages/addpanel/sub_goals_input.dart';

class AddGoalsPanel extends StatefulWidget {
  final VoidCallback onClose;

  const AddGoalsPanel({super.key, required this.onClose});

  @override
  State<AddGoalsPanel> createState() => _AddGoalsPanelState();
}

class _AddGoalsPanelState extends State<AddGoalsPanel> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleDone() {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    final subgoals = List<String>.from(subGoalsListNotifier.value)
        .where((s) => s.trim().isNotEmpty)
        .toList();

    if (title.isEmpty) return;

    GoalLists.goals.add(Goals(
      title: title,
      description: description,
      subgoals: subgoals.isNotEmpty ? subgoals : null,
      reminderTime: reminderTimeNotifier.value,
    ));

    _titleController.clear();
    _descriptionController.clear();
    subGoalsListNotifier.value = [];
    reminderTimeNotifier.value = null;
    filteredGoals.value = applyFilter();
    goalUpdateNotifier.value++;

    widget.onClose();
  }

  void _handleBack() {
    _titleController.clear();
    _descriptionController.clear();
    subGoalsListNotifier.value = [];
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Add Goals'),
        leading: IconButton(
            onPressed: _handleBack, icon: const Icon(Icons.arrow_back)),
        actions: [
          TextButton(
            onPressed: () {_handleDone(); },
            child:
                Text('Done', style: TextStyle(color: theme.colorScheme.primary)),
          ),
        ],
      ),
      body: Column(
        children: [
          GoalsInput(
            titleController: _titleController,
            descriptionController: _descriptionController,
          ),
          Padding(
              padding: const EdgeInsetsGeometry.all(20), child: RemindMe()),
          const SubGoalsInput()
        ],
      ),
      floatingActionButton: const AddSubGoals(),
    );
  }
}
