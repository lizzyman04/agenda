import 'package:flutter/foundation.dart';

/// The bottom-navigation tabs, in display order.
enum AppTab { today, tasks, finance }

/// The selected tab.
///
/// Shared so a notification tap, or a shortcut on Hoje, can change tabs from
/// outside the shell.
final ValueNotifier<AppTab> appTab = ValueNotifier<AppTab>(AppTab.today);
