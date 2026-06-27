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
        final theme = Theme.of(context);
        final currentGoals = subGoalsListNotifier.value;

        while (_controllers.length < currentGoals.length) {
          final newIndex = _controllers.length;
          final controller = TextEditingController(text: currentGoals[newIndex]);

          controller.addListener(() {
            subGoalsListNotifier.value[newIndex] = controller.text;
          });
          _controllers.add(controller);
        }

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
                  controller: _controllers[index],
                  style: TextStyle(fontSize: 15, color: theme.colorScheme.onSurface),
                  decoration: InputDecoration(
                    hintText: 'My Sub Goal',
                    hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                    label: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [Text('New Sub Goal')],
                    ),
                    labelStyle: TextStyle(color: theme.colorScheme.primary),
                    enabledBorder: InputBorder.none,
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.colorScheme.primary),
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
