import 'package:flutter/material.dart';

class GoalsInput extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;

  const GoalsInput({
    super.key,
    required this.titleController,
    required this.descriptionController,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsetsGeometry.all(20),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: titleController,
                style: TextStyle(fontSize: 15, color: theme.colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: 'My Goal',
                  hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                  label: Row(
                    children: [
                      Icon(Icons.add, color: theme.colorScheme.primary),
                      const Text('Add Title')
                    ],
                  ),
                  labelStyle: TextStyle(color: theme.colorScheme.primary),
                  enabledBorder: InputBorder.none,
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.colorScheme.primary)),
                ),
              ),
              const SizedBox(height: 0),
              TextField(
                controller: descriptionController,
                style: TextStyle(fontSize: 15, color: theme.colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: 'My goal to complete',
                  hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                  label: Row(
                    children: [
                      Icon(Icons.add, color: theme.colorScheme.primary),
                      const Text('Add Description')
                    ],
                  ),
                  labelStyle: TextStyle(color: theme.colorScheme.primary),
                  enabledBorder: InputBorder.none,
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: theme.colorScheme.primary)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
