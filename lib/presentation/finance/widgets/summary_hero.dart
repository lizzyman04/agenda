import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';

/// The figures at the top of a finance list: one large amount, the lines
/// under it and, with [progress], a bar.
class SummaryHero extends StatelessWidget {
  const SummaryHero({
    required this.label,
    required this.amount,
    this.lines = const [],
    this.note,
    this.progress,
    super.key,
  });

  final String label;

  /// Already formatted for the screen, like the amounts in [lines].
  final String amount;

  /// A name and its amount.
  final List<(String, String)> lines;
  final String? note;

  /// From 0 to 1.
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final ink = colors.onFill;
    final line = text.bodyLarge!.copyWith(color: ink);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.fill,
        borderRadius: BorderRadius.circular(AgendaRadii.hero),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: line),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              amount,
              style: agendaNumbers(
                TextStyle(fontSize: 38, color: ink, height: 1.2),
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          if (progress case final progress?) ...[
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: progress.clamp(0, 1).toDouble(),
                minHeight: 10,
                borderRadius: BorderRadius.circular(5),
                color: ink,
                backgroundColor: ink.withValues(alpha: 0.25),
              ),
            ),
          ],
          const SizedBox(height: 12),
          for (final (name, value) in lines)
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 8,
              children: [
                Text(name, style: line),
                Text(value, style: agendaNumbers(line)),
              ],
            ),
          if (note case final note?) ...[
            const SizedBox(height: 8),
            Text(note, style: text.bodySmall?.copyWith(color: ink)),
          ],
        ],
      ),
    );
  }
}
