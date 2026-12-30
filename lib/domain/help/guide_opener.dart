/// Opens the guides of the AGENDA site in the browser.
///
/// The browser makes the request; the app has no network access.
// One method on purpose: infrastructure implements it, tests fake it.
// ignore: one_member_abstracts
abstract interface class GuideOpener {
  /// Opens them in Portuguese or, if not [portuguese], in English. False when
  /// there is no browser.
  Future<bool> open({required bool portuguese});
}
