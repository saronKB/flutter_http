import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/colors.dart';
import '../../core/helpers.dart';
import '../../data/models/water_entry_model.dart';
import '../../providers/water_provider.dart';

class SimpleCalendar extends StatelessWidget {
  final Map<DateTime, WaterEntryModel> entries;
  final int dailyGoal;

  const SimpleCalendar({
    super.key,
    required this.entries,
    required this.dailyGoal,
  });

  @override
  Widget build(BuildContext context) {
    final today = DateHelpers.dateOnly(DateTime.now());
    final days =
        List.generate(14, (i) => today.subtract(Duration(days: 13 - i)));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Wrap(
          spacing: 6,
          runSpacing: 6,
          children: days.map((d) {
            final entry = entries[d];

            // ✅ Only mark blue if checkbox is ticked (completed)
            Color color;
            if (entry == null) {
              color = AppColors.empty; // gray if no entry
            } else if (entry.completed) {
              color = AppColors.babyBlue; // blue when user ticks checkbox
            } else {
              color = AppColors.goalMissed; // red if not completed
            }

            return GestureDetector(
              onTap: () {
                if (entry != null) {
                  // tapping a day toggles completion too
                  context.read<WaterProvider>().toggleCompletion(d);
                }
              },
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
