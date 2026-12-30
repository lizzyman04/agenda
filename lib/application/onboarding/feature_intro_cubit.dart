import 'package:agenda/core/constants/storage_keys.dart';
import 'package:agenda/core/failures/result.dart';
import 'package:agenda/domain/finance/budget/budget_repository.dart';
import 'package:agenda/domain/finance/debt/debt_repository.dart';
import 'package:agenda/domain/finance/goal/goal_repository.dart';
import 'package:agenda/domain/finance/recurring/recurring_payment_repository.dart';
import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/domain/tasks/item_repository.dart';
import 'package:agenda/domain/tasks/item_type.dart';
import 'package:agenda/domain/tasks/size_category.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Which unused feature to introduce, and when (UX-13).
///
/// The state is the user's choice, on until switched off. Use is read from the
/// user's own data; only features that leave none (the calendar, the backup)
/// are remembered when opened. Nothing leaves the device.
@injectable
class FeatureIntroCubit extends Cubit<bool> {
  FeatureIntroCubit(
    this._prefs,
    this._items,
    this._budgets,
    this._goals,
    this._debts,
    this._payments,
  ) : super(_prefs.getBool(StorageKeys.featureIntroEnabled) ?? true);

  final SharedPreferences _prefs;
  final ItemRepository _items;
  final BudgetRepository _budgets;
  final GoalRepository _goals;
  final DebtRepository _debts;
  final RecurringPaymentRepository _payments;

  /// Whether enough time went by since the last introduction. Never when the
  /// clock was set back.
  bool isDue(DateTime now) {
    final last = _prefs.getInt(StorageKeys.featureIntroLast);
    if (!state) return false;
    if (last == null) return true;
    return now.millisecondsSinceEpoch - last >= featureIntroGap.inMilliseconds;
  }

  /// The feature to introduce, or null when every one was used.
  Future<AppFeature?> next(DateTime now) async => nextFeature(
    used: {..._read(StorageKeys.featuresOpened), ...await _usedByData(now)},
    introduced: _read(StorageKeys.featuresIntroduced),
  );

  Future<void> markIntroduced(AppFeature feature, DateTime now) async {
    await restart(now);
    await _write(StorageKeys.featuresIntroduced, [
      for (final f in _read(StorageKeys.featuresIntroduced))
        if (f != feature) f,
      feature,
    ]);
  }

  /// Starts the wait again, for example after the first tour.
  Future<void> restart(DateTime now) => _prefs.setInt(
    StorageKeys.featureIntroLast,
    now.millisecondsSinceEpoch,
  );

  /// Remembers that [feature] was opened.
  Future<void> markOpened(AppFeature feature) async {
    final opened = _read(StorageKeys.featuresOpened);
    if (opened.contains(feature)) return;
    await _write(StorageKeys.featuresOpened, [...opened, feature]);
  }

  Future<void> setEnabled({required bool enabled}) async {
    emit(enabled);
    await _prefs.setBool(StorageKeys.featureIntroEnabled, enabled);
  }

  Future<Set<AppFeature>> _usedByData(DateTime now) async {
    final tasks = _list(await _items.getItemsByType(ItemType.task));
    final projects = _list(await _items.getItemsByType(ItemType.project));
    final budgets = _list(await _budgets.getForMonth(now.month, now.year));
    final goals = _list(await _goals.getActiveGoals());
    final debts = _list(await _debts.getDebts());
    final payments = _list(await _payments.getPayments());
    bool any(bool Function(Item task) test) => tasks.any(test);
    return {
      if (any((t) => t.recurrenceRule?.isNotEmpty ?? false))
        AppFeature.recurringTask,
      if (any((t) => t.sizeCategory != SizeCategory.none)) AppFeature.planner,
      if (any((t) => t.isUrgent || t.isImportant)) AppFeature.matrix,
      if (any((t) => t.gtdContext != null || t.waitingFor != null))
        AppFeature.gtd,
      if (projects.isNotEmpty) AppFeature.project,
      if (budgets.isNotEmpty) AppFeature.budget,
      if (goals.isNotEmpty) AppFeature.goal,
      if (debts.isNotEmpty) AppFeature.debt,
      if (payments.isNotEmpty) AppFeature.recurringPayment,
      if (_prefs.getBool(StorageKeys.pinConfigured) ?? false) AppFeature.pin,
    };
  }

  static List<T> _list<T>(Result<List<T>> result) =>
      result is Success<List<T>> ? result.value : const [];

  List<AppFeature> _read(String key) => [
    for (final name in _prefs.getStringList(key) ?? const <String>[])
      ...AppFeature.values.where((f) => f.name == name),
  ];

  Future<void> _write(String key, List<AppFeature> features) =>
      _prefs.setStringList(key, [for (final f in features) f.name]);
}
