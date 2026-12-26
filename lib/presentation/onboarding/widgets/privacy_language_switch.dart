import 'package:agenda/application/shared/locale/locale_cubit.dart';
import 'package:agenda/presentation/shared/widgets/view_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Português / English switch at the top of the first-launch privacy
/// statement (D-12, D-11). A change calls [LocaleCubit.setLocale], which
/// re-renders the statement in the chosen language instantly.
///
/// The labels are endonyms and stay the same in both locales, so they are
/// constants here rather than ARB strings.
class PrivacyLanguageSwitch extends StatelessWidget {
  const PrivacyLanguageSwitch({super.key});

  static const String _portugueseLabel = 'Português';
  static const String _englishLabel = 'English';

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleCubit>().state.locale;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: ViewSwitcher<Locale>(
        options: {
          const Locale('pt', 'BR'): _portugueseLabel,
          const Locale('en'): _englishLabel,
        },
        selected: locale,
        onSelected: context.read<LocaleCubit>().setLocale,
      ),
    );
  }
}
