class DateHelpers {
  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static String toApiDate(DateTime d) => "${d.year.toString().padLeft(4, '0')}-"
      "${d.month.toString().padLeft(2, '0')}-"
      "${d.day.toString().padLeft(2, '0')}";

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
