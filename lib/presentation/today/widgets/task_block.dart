import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:agenda/domain/tasks/item.dart';
import 'package:agenda/presentation/tasks/widgets/task_check.dart';
import 'package:flutter/material.dart';

/// What a task on Hoje can do.
typedef TaskCallback = void Function(Item item);

/// A big or medium task as a block of colour: the size is the message.
/// Completing it rounds the block.
class TaskBlock extends StatelessWidget {
  const TaskBlock.big({
    required this.item,
    required this.onOpen,
    required this.onToggle,
    super.key,
  }) : tone = null,
       hero = false;

  /// [tone] 0, 1 and 2 are sun, mint and coral.
  const TaskBlock.medium({
    required this.item,
    required int this.tone,
    required this.onOpen,
    required this.onToggle,
    super.key,
  }) : hero = false;

  /// The task on its own page: as large as a big one, with the whole title,
  /// blue without a [tone].
  const TaskBlock.hero({
    required this.item,
    required this.tone,
    required this.onOpen,
    required this.onToggle,
    super.key,
  }) : hero = true;

  final Item item;
  final int? tone;
  final bool hero;
  final TaskCallback onOpen;

  /// Null when the task cannot be toggled from here.
  final TaskCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = AgendaColors.of(context);
    final text = Theme.of(context).textTheme;
    final scaler = MediaQuery.textScalerOf(context);
    final big = hero || tone == null;
    final fill = switch (tone) {
      null => colors.fill,
      0 => colors.sun,
      1 => colors.mint,
      _ => colors.coral,
    };
    final ink = tone == null ? colors.onFill : colors.onBlock;
    final time = item.dueTimeMinutes;
    final done = item.isCompleted;
    final radius = BorderRadius.circular(
      big ? (done ? 80 : AgendaRadii.hero) : (done ? 44 : 24),
    );
    return AnimatedContainer(
      duration: shapeDuration(context),
      curve: Curves.easeOutCubic,
      constraints: BoxConstraints(minHeight: big ? 158 : 128),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: fill, borderRadius: radius),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: () => onOpen(item),
          child: Padding(
            padding:
                big
                    ? const EdgeInsets.fromLTRB(22, 20, 22, 12)
                    : const EdgeInsets.fromLTRB(12, 14, 8, 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines:
                      hero || scaler.scale(10) > 14 ? null : (big ? 3 : 4),
                  overflow: TextOverflow.fade,
                  // The big title is already large; more would split words.
                  textScaler: big ? scaler.clamp(maxScaleFactor: 1.4) : scaler,
                  style: (big ? text.headlineLarge : text.titleSmall)?.copyWith(
                    color: ink,
                    height: big ? null : 1.16,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Transform.translate(
                      offset: Offset(big ? 0 : -11, 0),
                      child: TaskCheck(
                        item: item,
                        color: ink,
                        mark: fill,
                        size: big ? 46 : 26,
                        onToggle:
                            onToggle == null ? null : () => onToggle!(item),
                      ),
                    ),
                    if (time != null)
                      Flexible(
                        child: Text(
                          formatDayMinutes(time),
                          style: agendaNumbers(
                            (big ? text.titleLarge! : text.labelMedium!)
                                .copyWith(color: ink),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// [minutes] since midnight as `HH:mm`.
String formatDayMinutes(int minutes) =>
    '${'${minutes ~/ 60}'.padLeft(2, '0')}:'
    '${'${minutes % 60}'.padLeft(2, '0')}';
