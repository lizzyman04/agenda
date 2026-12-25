import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// How long shapes take to change; zero when the system asks for less motion.
Duration shapeDuration(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 350);

/// The round check of a task, which turns into a rounded square when done.
///
/// [color] draws the ring and the filled shape, [mark] the tick on it. A
/// null [onToggle] shows the state only.
class TaskCheck extends StatelessWidget {
  const TaskCheck({
    required this.item,
    required this.color,
    required this.mark,
    required this.onToggle,
    this.size = 26,
    super.key,
  });

  final Item item;
  final Color color;
  final Color mark;
  final VoidCallback? onToggle;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final done = item.isCompleted;
    return Semantics(
      container: true,
      button: onToggle != null,
      checked: done,
      enabled: onToggle != null,
      label: switch (done) {
        _ when onToggle == null => item.title,
        true => l10n.todayReopen(item.title),
        false => l10n.todayComplete(item.title),
      },
      child: InkResponse(
        onTap: onToggle,
        radius: 26,
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: AnimatedContainer(
              duration: shapeDuration(context),
              curve: Curves.easeOutBack,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: done ? color : color.withValues(alpha: 0),
                border: Border.all(color: color, width: size > 30 ? 3 : 2),
                borderRadius: BorderRadius.circular(
                  done ? size * 0.34 : size / 2,
                ),
              ),
              child:
                  done
                      ? Icon(Icons.check, size: size * 0.66, color: mark)
                      : null,
            ),
          ),
        ),
      ),
    );
  }
}
