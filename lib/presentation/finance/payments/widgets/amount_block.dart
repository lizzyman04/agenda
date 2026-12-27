import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';

/// A block of colour with one large amount, a line on each side of it and,
/// with [progress], a bar.
class AmountBlock extends StatelessWidget {
  const AmountBlock({
    required this.color,
    required this.label,
    required this.amount,
    required this.detail,
    this.progress,
    super.key,
  });

  /// One of the block colours of [AgendaColors].
  final Color color;
  final String label;

  /// Already formatted for the screen.
  final String amount;
  final String detail;

  /// From 0 to 1.
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final ink = AgendaColors.of(context).onBlock;
    final line = agendaNumbers(text.bodyMedium!.copyWith(color: ink));
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AgendaRadii.block),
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
                TextStyle(fontSize: 44, height: 1.2, color: ink),
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 32),
          Text(detail, style: line),
          if (progress case final progress?) ...[
            const SizedBox(height: 8),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: progress.clamp(0, 1).toDouble(),
                minHeight: 10,
                borderRadius: BorderRadius.circular(5),
                color: ink,
                backgroundColor: ink.withValues(alpha: 0.18),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
