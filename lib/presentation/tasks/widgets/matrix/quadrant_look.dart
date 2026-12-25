import 'package:agenda/config/theme/agenda_colors.dart';
import 'package:agenda/domain/tasks/eisenhower_quadrant.dart';
import 'package:agenda/generated/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// The words and colours of a quadrant.
extension QuadrantLook on EisenhowerQuadrant {
  String title(AppLocalizations l10n) => switch (this) {
    EisenhowerQuadrant.doNow => l10n.eisenhowerDoNow,
    EisenhowerQuadrant.schedule => l10n.eisenhowerSchedule,
    EisenhowerQuadrant.delegate => l10n.eisenhowerDelegate,
    EisenhowerQuadrant.eliminate => l10n.eisenhowerEliminate,
  };

  /// What the quadrant means, for when the axes are not in view.
  String meaning(AppLocalizations l10n) => switch (this) {
    EisenhowerQuadrant.doNow => l10n.matrixDoNowMeaning,
    EisenhowerQuadrant.schedule => l10n.matrixScheduleMeaning,
    EisenhowerQuadrant.delegate => l10n.matrixDelegateMeaning,
    EisenhowerQuadrant.eliminate => l10n.matrixEliminateMeaning,
  };

  String empty(AppLocalizations l10n) => switch (this) {
    EisenhowerQuadrant.doNow => l10n.matrixDoNowEmpty,
    EisenhowerQuadrant.schedule => l10n.matrixScheduleEmpty,
    EisenhowerQuadrant.delegate => l10n.matrixDelegateEmpty,
    EisenhowerQuadrant.eliminate => l10n.matrixEliminateEmpty,
  };

  Color fill(BuildContext context) {
    final colors = AgendaColors.of(context);
    return switch (this) {
      EisenhowerQuadrant.doNow => colors.fill,
      EisenhowerQuadrant.schedule => colors.sun,
      EisenhowerQuadrant.delegate => colors.mint,
      EisenhowerQuadrant.eliminate =>
        Theme.of(context).colorScheme.surfaceContainerLow,
    };
  }

  /// Text and icons on [fill].
  Color ink(BuildContext context) {
    final colors = AgendaColors.of(context);
    return switch (this) {
      EisenhowerQuadrant.doNow => colors.onFill,
      EisenhowerQuadrant.schedule ||
      EisenhowerQuadrant.delegate => colors.onBlock,
      EisenhowerQuadrant.eliminate => Theme.of(context).colorScheme.onSurface,
    };
  }
}
