import 'package:agenda/domain/notifications/rules/hemisphere.dart';
import 'package:timezone/timezone.dart' as tz;

/// The hemisphere of the device's time zone.
///
/// When the zone is unknown, English assumes north and Portuguese south.
Hemisphere deviceHemisphere(String localeCode) {
  final known =
      tz.timeZoneDatabase.isInitialized ? hemisphereOf(tz.local.name) : null;
  return known ?? (localeCode == 'en' ? Hemisphere.north : Hemisphere.south);
}
