/// What the app introduces one at a time, the most useful first (UX-13).
enum AppFeature {
  calendar,
  recurringTask,
  planner,
  budget,
  matrix,
  recurringPayment,
  goal,
  backup,
  project,
  debt,
  gtd,
  pin,
}

/// How long to wait between two introductions.
const Duration featureIntroGap = Duration(days: 7);

/// The feature to introduce next, or null when all were used.
///
/// Those never introduced come first, in enum order; then the one introduced
/// longest ago. [introduced] is oldest first.
AppFeature? nextFeature({
  required Set<AppFeature> used,
  required List<AppFeature> introduced,
}) {
  for (final feature in AppFeature.values) {
    if (!introduced.contains(feature) && !used.contains(feature)) {
      return feature;
    }
  }
  for (final feature in introduced) {
    if (!used.contains(feature)) return feature;
  }
  return null;
}
