/// The parts of the day in the week view.
enum DayPart {
  morning(startMinutes: 0, suggestedMinutes: 9 * 60),
  afternoon(startMinutes: 12 * 60, suggestedMinutes: 14 * 60),
  evening(startMinutes: 18 * 60, suggestedMinutes: 19 * 60);

  const DayPart({required this.startMinutes, required this.suggestedMinutes});

  /// The part [minutes] since midnight belong to.
  factory DayPart.of(int minutes) =>
      values.lastWhere((part) => minutes >= part.startMinutes);

  final int startMinutes;

  /// The time offered for a new task in this part of the day.
  final int suggestedMinutes;
}
