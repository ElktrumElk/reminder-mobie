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

  Widget _buildFilterButton(int index) {
    final theme = Theme.of(context);
    final isActive = activeFilterIndex == index;

    return FilledButton(
      onPressed: () {
        setState(() {
          activeFilterIndex = index;
        });
        filteredGoals.value = applyFilter();
      },
      style: FilledButton.styleFrom(
        backgroundColor: isActive ? theme.colorScheme.primary : Colors.transparent,
        foregroundColor: isActive
            ? theme.colorScheme.onPrimary
            : theme.colorScheme.onSurface,
        side: BorderSide(
          color: isActive ? Colors.transparent : theme.colorScheme.outlineVariant,
        ),
      ),
      child: Text(filters[index],),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      children: [
        _buildFilterButton(0),
        const SizedBox(width: 10),
        _buildFilterButton(1),
        const SizedBox(width: 10),
        _buildFilterButton(2),
        const SizedBox(width: 10),
        _buildFilterButton(3),
      ],
    );
  }
}
