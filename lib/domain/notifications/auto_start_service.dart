/// The auto-start switch some Android makers add on top of Android.
///
/// While it is off, the maker's system drops every alarm of an app that was
/// swiped away, so no reminder arrives. Android offers no way to read it.
abstract interface class AutoStartService {
  /// Whether this device comes from a maker known for that switch. Never
  /// throws; false on iOS.
  Future<bool> isManaged();

  /// Opens the maker's auto-start page or, failing that, the system page of
  /// this app. True when a page was opened. Never throws.
  Future<bool> openSettings();
}
