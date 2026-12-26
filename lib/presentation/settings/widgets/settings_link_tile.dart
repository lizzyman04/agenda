import 'dart:async';

import 'package:agenda/presentation/shared/widgets/card_section.dart';
import 'package:flutter/material.dart';

/// A row that pushes a feature page. Subtitles wrap; nothing is ellipsized.
class SettingsLinkTile extends StatelessWidget {
  const SettingsLinkTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.builder,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: RowIcon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap:
          () => unawaited(
            Navigator.of(
              context,
            ).push(MaterialPageRoute<void>(builder: builder)),
          ),
    );
  }
}
