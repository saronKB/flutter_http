class WaterEntryModel {
  final String id;
  final String date;
  final int glasses;
  final bool completed;

  WaterEntryModel({
    required this.id,
    required this.date,
    required this.glasses,
    this.completed = false,
  });

  factory WaterEntryModel.fromJson(Map<String, dynamic> json) {
    return WaterEntryModel(
      id: json['_id'] ?? '',
      date: json['date'],
      glasses: json['glasses'] ?? 0,
      completed: json['completed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        "date": date,
        "glasses": glasses,
        "completed": completed,
      };
}
