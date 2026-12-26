/// Sentinel value used by `Item.copyWith` to distinguish "not provided"
/// from "explicitly set to null" for nullable fields.
///
/// It is the default of those arguments and means "keep the value". Pass null
/// to clear a field:
/// ```dart
/// item.copyWith(dueDate: null);       // sets dueDate to null
/// item.copyWith(dueDate: someDate);   // sets dueDate to someDate
/// item.copyWith();                    // keeps existing dueDate
/// ```
const Object clearField = _Absent();

final class _Absent {
  const _Absent();
}
