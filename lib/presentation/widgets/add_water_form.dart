import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/water_provider.dart';

class AddWaterForm extends StatefulWidget {
  const AddWaterForm({super.key});

  @override
  State<AddWaterForm> createState() => _AddWaterFormState();
}

class _AddWaterFormState extends State<AddWaterForm> {
  final _formKey = GlobalKey<FormState>();
  final controller = TextEditingController();
  DateTime? selectedDate;
  bool completed = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<WaterProvider>();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Date picker
            TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: selectedDate == null
                    ? "Select Day"
                    : "Selected: ${selectedDate!.toLocal().toString().split(' ')[0]}",
                suffixIcon: const Icon(Icons.calendar_today),
              ),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now().subtract(const Duration(days: 30)),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (picked != null) setState(() => selectedDate = picked);
              },
              validator: (_) =>
                  selectedDate == null ? "Please select a day" : null,
            ),

            // Target ml
            TextFormField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Target (ml)"),
              validator: (_) =>
                  controller.text.isEmpty ? "Please enter target ml" : null,
            ),

            // Completion checkbox
            CheckboxListTile(
              title: const Text("Mark as completed"),
              value: completed,
              onChanged: (val) => setState(() => completed = val ?? false),
            ),

            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  final value = int.tryParse(controller.text) ?? 0;
                  await provider.addOrUpdate(
                    selectedDate ?? DateTime.now(),
                    value,
                    completed: completed,
                  );
                  Navigator.pop(context); // close modal
                }
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
