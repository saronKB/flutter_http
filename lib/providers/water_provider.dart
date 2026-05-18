import 'package:flutter/material.dart';
import '../core/helpers.dart';
import '../data/models/water_entry_model.dart';
import '../data/datasources/water_remote_datasource.dart';

class WaterProvider extends ChangeNotifier {
  final _remote = WaterRemoteDataSource();

  List<WaterEntryModel> entries = [];
  int dailyGoal = 8;

  /// Load all entries from backend
  Future<void> load() async {
    entries = await _remote.fetchAll();
    notifyListeners();
  }

  /// Map keyed by normalized date
  Map<DateTime, WaterEntryModel> get map {
    return {
      for (var e in entries) DateHelpers.dateOnly(DateTime.parse(e.date)): e,
    };
  }

  /// Add or update entry
  Future<void> addOrUpdate(DateTime date, int glasses,
      {bool completed = false}) async {
    final day = DateHelpers.dateOnly(date);
    final existing = map[day];

    final model = WaterEntryModel(
      id: existing?.id ?? '',
      date: DateHelpers.toApiDate(day),
      glasses: glasses,
      completed: completed,
    );

    if (existing == null) {
      await _remote.add(model);
    } else {
      await _remote.update(existing.id, model);
    }

    await load();
  }

  /// Toggle completion for a given date
  Future<void> toggleCompletion(DateTime date) async {
    final key = DateHelpers.dateOnly(date);
    final existing = map[key];
    if (existing != null) {
      final updated = WaterEntryModel(
        id: existing.id,
        date: DateHelpers.toApiDate(key),
        glasses: existing.glasses,
        completed: !existing.completed,
      );
      await _remote.update(existing.id, updated);
      await load();
    }
  }

  /// Delete entry
  Future<void> deleteEntry(String id) async {
    await _remote.delete(id);
    await load();
  }

  /// Edit entry directly
  Future<void> editEntry(WaterEntryModel updated) async {
    await _remote.update(updated.id, updated);
    await load();
  }
}
