import 'package:flutter/material.dart';
import 'package:reminder/components/card/reminder_card.dart';

class FilterButton extends StatefulWidget {
  const FilterButton({super.key});

  @override
  State<FilterButton> createState() => _FilterButtonState();
}

int activeFilterIndex = 0;

List<Goals> applyFilter() {
  switch (activeFilterIndex) {
    case 1:
      return GoalLists.goals.where((x) => x.isOnset).toList();
    case 2:
      return GoalLists.goals.where((x) => !x.isOnset).toList();
    case 3:
      return GoalLists.goals.where((x) => x.isCompleted).toList();
    default:
      return List.from(GoalLists.goals);
  }
}

class _FilterButtonState extends State<FilterButton> {
  List<String> filters = ['All', 'onSet', 'Unactive', 'Completed'];

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,

      children: [

        FilledButton(

          onPressed: () {
            setState(() {
              activeFilterIndex = 0;
            });
            filteredGoals.value = applyFilter();
          },

          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(
              activeFilterIndex == 0 ? Colors.deepOrange : Colors.transparent,
            ),
            foregroundColor: WidgetStateProperty.all(
              activeFilterIndex == 0 ? Colors.white : Colors.black,
            ),
            side: WidgetStateProperty.all(
              BorderSide(
                color: activeFilterIndex == 0 ? Colors.transparent : Colors.grey,
              ),
            ),
          ),
          child: Text(filters[0]),
        ),

        const SizedBox(width: 10),
        FilledButton(
          onPressed: () {
            setState(() {
              activeFilterIndex = 1;
            });
            filteredGoals.value = applyFilter();
          },

          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(
              activeFilterIndex == 1 ? Colors.deepOrange : Colors.transparent,
            ),
            foregroundColor: WidgetStateProperty.all(
              activeFilterIndex == 1 ? Colors.white : Colors.black,
            ),
            side: WidgetStateProperty.all(
              BorderSide(
                color: activeFilterIndex == 1 ? Colors.transparent : Colors.grey,
              ),
            ),
          ),

          child: Text(filters[1]),
        ),
        const SizedBox(width: 10),
        FilledButton(
          onPressed: () {
            setState(() {
              activeFilterIndex = 2;
            });
            filteredGoals.value = applyFilter();
          },

          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(
              activeFilterIndex == 2 ? Colors.deepOrange : Colors.transparent,
            ),
            foregroundColor: WidgetStateProperty.all(
              activeFilterIndex == 2 ? Colors.white : Colors.black,
            ),
            side: WidgetStateProperty.all(
              BorderSide(
                color: activeFilterIndex == 2 ? Colors.transparent : Colors.grey,
              ),
            ),
          ),

          child: Text(filters[2]),
        ),

        const SizedBox(width: 10),
        FilledButton(
          onPressed: () {
            setState(() {
              activeFilterIndex = 3;
            });
            filteredGoals.value = applyFilter();
          },

          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(
              activeFilterIndex == 3 ? Colors.deepOrange : Colors.transparent,
            ),
            foregroundColor: WidgetStateProperty.all(
              activeFilterIndex == 3 ? Colors.white : Colors.black,
            ),
            side: WidgetStateProperty.all(
              BorderSide(
                color: activeFilterIndex == 3 ? Colors.transparent : Colors.grey,
              ),
            ),
          ),

          child: Text(filters[3]),
        ),
      ],
    );
  }
}
