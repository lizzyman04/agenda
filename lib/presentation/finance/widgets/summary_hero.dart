import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/config/theme/agenda_theme.dart';
import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';

/// The figures at the top of a finance list: one large amount, with
/// [progress] a bar, and smaller figures side by side.
class SummaryHero extends StatelessWidget {
  const SummaryHero({
    required this.label,
    required this.amount,
    this.figures = const [],
    this.progress,
    super.key,
  });

  final String label;

  /// Already formatted for the screen, like the amounts in [figures].
  final String amount;

  /// A name and its amount.
  final List<(String, String)> figures;

  /// From 0 to 1.
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = AgendaColors.of(context);
    final ink = colors.onFill;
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
          Text(label, style: text.bodyLarge?.copyWith(color: ink)),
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
          if (figures.isNotEmpty) const SizedBox(height: 16),
          HeroFigures(figures),
        ],
      ),
    );
  }
}

/// Names and their amounts, side by side on a coloured card; one below the
/// other with large text.
class HeroFigures extends StatelessWidget {
  const HeroFigures(this.figures, {this.small = false, super.key});

  final List<(String, String)> figures;

  /// Amounts small enough for three long ones to keep the same size.
  final bool small;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(10) > 14
          ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [for (final figure in figures) _Figure(figure, small)],
          )
          : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              for (final figure in figures)
                Expanded(child: _Figure(figure, small)),
            ],
          );
}

class _Figure extends StatelessWidget {
  const _Figure(this.figure, this.small);

  final (String, String) figure;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final ink = AgendaColors.of(context).onFill;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(figure.$1, style: text.bodySmall?.copyWith(color: ink)),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              figure.$2,
              style: agendaNumbers(
                (small ? text.bodySmall! : text.bodyLarge!).copyWith(
                  color: ink,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
