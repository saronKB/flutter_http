// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart'; // add this package in pubspec.yaml
import '../../providers/water_provider.dart';
import '../widgets/simple_calendar.dart';
import '../widgets/add_water_form.dart';
import '../widgets/water_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WaterProvider>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 110, // taller header
        title: Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Water Tracker",
                style: GoogleFonts.poppins(
                  // natural, clean font
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '“Pure water is the world\'s first and foremost medicine.”',
                style: GoogleFonts.lora(
                  // elegant serif font for quotes
                  fontStyle: FontStyle.italic,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "— Slovakian Proverb",
                style: GoogleFonts.robotoSlab(
                  // softer font for attribution
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SimpleCalendar(entries: provider.map, dailyGoal: provider.dailyGoal),
          const SizedBox(height: 20),
          ...provider.entries.map(
            (entry) => WaterCard(entry: entry, dailyGoal: provider.dailyGoal),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) => const AddWaterForm(),
          );
        },
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
