import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/colors.dart';
import '../../data/models/water_entry_model.dart';
import '../../providers/water_provider.dart';
import 'edit_water_form.dart';

class WaterCard extends StatelessWidget {
  final WaterEntryModel entry;
  final int dailyGoal;

  const WaterCard({super.key, required this.entry, required this.dailyGoal});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<WaterProvider>();
    final metGoal = entry.glasses >= dailyGoal;

    return Card(
      child: ListTile(
        leading: Checkbox(
          value: entry.completed,
          activeColor: AppColors.babyBlue,
          onChanged: (val) async {
            await provider.toggleCompletion(DateTime.parse(entry.date));
          },
        ),
        title: Text("${entry.glasses} ml"),
        subtitle: Text(entry.date),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.orange),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (_) => EditWaterForm(entry: entry),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () async {
                await provider.deleteEntry(entry.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
