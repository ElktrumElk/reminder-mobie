import 'package:flutter/material.dart';

import 'package:reminder/pages/addpanel/add_sub_goals.dart';

class SubGoalsInput extends StatefulWidget {
  const SubGoalsInput({super.key});

  @override
  State<SubGoalsInput> createState() => _SubGoalsInputState();
}

class _SubGoalsInputState extends State<SubGoalsInput> {

  final List<TextEditingController> _controllers = [];

  @override
  void dispose() {
    // Memory leak clean-up safety loop rules
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: subGoalsListNotifier,
      builder: (context, child) {
        final currentGoals = subGoalsListNotifier.value;

        // Synchronize our controller instances array length to match the notifier data slots lengths
        while (_controllers.length < currentGoals.length) {
          final newIndex = _controllers.length;
          final controller = TextEditingController(text: currentGoals[newIndex]);

          // Capture user text typing modifications back into our source notifier dataset directly
          controller.addListener(() {
            subGoalsListNotifier.value[newIndex] = controller.text;
          });
          _controllers.add(controller);
        }

        // If list cleared or shrunk externally, trim controllers cache arrays sizes safely
        while (_controllers.length > currentGoals.length) {
          _controllers.removeLast().dispose();
        }

        return Container(
          padding: const EdgeInsets.all(20),
          child: ListView.builder(
            itemCount: currentGoals.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: TextField(
                  controller: _controllers[index], // Key Fix: Assigning the bound persistent memory engine!
                  style: const TextStyle(fontSize: 15, color: Colors.black),
                  decoration: InputDecoration(
                    hintText: 'My Sub Goal',
                    hintStyle: const TextStyle(color: Colors.grey),
                    label: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [Text('New Sub Goal')],
                    ),
                    labelStyle: const TextStyle(color: Colors.orange),
                    enabledBorder: InputBorder.none,
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.deepOrange),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
