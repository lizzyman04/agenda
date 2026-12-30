/// When to ask again after "not yet": four hours on, but still today; late in
/// the evening, the first minute of the next day.
DateTime askLater(DateTime now) {
  final later = now.add(const Duration(hours: 4));
  final tomorrow = DateTime(now.year, now.month, now.day + 1);
  return later.isBefore(tomorrow) ? later : tomorrow;
}
