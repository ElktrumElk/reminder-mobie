import 'package:flutter/material.dart';


final ValueNotifier<List<String>> subGoalsListNotifier = ValueNotifier<List<String>>([]);

class AddSubGoals extends StatelessWidget {
  const AddSubGoals({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        subGoalsListNotifier.value = [...subGoalsListNotifier.value, ""];

      },
      label: const Text('Add Subgoals', style: TextStyle(color: Colors.white),),
      icon: const Icon(Icons.add, color: Colors.white),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
    );
  }
}
