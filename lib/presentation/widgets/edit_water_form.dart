import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/water_provider.dart';
import '../../data/models/water_entry_model.dart';

class EditWaterForm extends StatefulWidget {
  final WaterEntryModel entry;
  const EditWaterForm({super.key, required this.entry});

  @override
  State<EditWaterForm> createState() => _EditWaterFormState();
}

class _EditWaterFormState extends State<EditWaterForm> {
  late TextEditingController controller;
  bool completed = false;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.entry.glasses.toString());
    completed = widget.entry.completed;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<WaterProvider>();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Target (ml)"),
          ),
          CheckboxListTile(
            title: const Text("Mark as completed"),
            value: completed,
            onChanged: (val) => setState(() => completed = val ?? false),
          ),
          ElevatedButton(
            onPressed: () async {
              final value = int.tryParse(controller.text) ?? 0;
              final updated = WaterEntryModel(
                id: widget.entry.id,
                date: widget.entry.date,
                glasses: value,
                completed: completed,
              );
              await provider.editEntry(updated);
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }
}
