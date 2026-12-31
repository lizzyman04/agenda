import 'package:agenda/config/theme/agenda_type.dart';
import 'package:flutter/material.dart';

/// A label and an amount on the money strip.
class StripFigure extends StatelessWidget {
  const StripFigure({
    required this.label,
    required this.value,
    required this.color,
    required this.onTap,
    this.big = false,
    this.end = false,
    super.key,
  });

  final String label;
  final String value;
  final Color color;
  final VoidCallback onTap;
  final bool big;
  final bool end;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Column(
          crossAxisAlignment:
              end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              label,
              textAlign: end ? TextAlign.end : TextAlign.start,
              style: text.labelMedium?.copyWith(color: color),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: agendaNumbers(
                  (big ? text.titleLarge! : text.titleSmall!).copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
