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
    return Container(
      padding: const EdgeInsetsGeometry.all(20),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: titleController,
                style: const TextStyle(fontSize: 15, color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'My Goal',
                  hintStyle: const TextStyle(color: Colors.grey),
                  label: Row(
                    children: [
                      Icon(Icons.add, color: Colors.orange),
                      const Text('Add Title')
                    ],
                  ),
                  labelStyle: const TextStyle(color: Colors.orange),
                  enabledBorder: InputBorder.none,
                  focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.deepOrange)),
                ),
              ),
              const SizedBox(height: 0),
              TextField(
                controller: descriptionController,
                style: const TextStyle(fontSize: 15, color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'My goal to complete',
                  hintStyle: const TextStyle(color: Colors.grey),
                  label: Row(
                    children: [
                      Icon(Icons.add, color: Colors.orange),
                      const Text('Add Description')
                    ],
                  ),
                  labelStyle: const TextStyle(color: Colors.orange),
                  enabledBorder: InputBorder.none,
                  focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.deepOrange)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}