import 'dart:async';

import 'package:flutter/material.dart';

/// Scrolls to [child], the current hour or month, when it first appears.
class ShowNow extends StatefulWidget {
  const ShowNow({required this.child, super.key});

  final Widget child;

  @override
  State<ShowNow> createState() => _ShowNowState();
}

class _ShowNowState extends State<ShowNow> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(Scrollable.ensureVisible(context, alignment: 0.3));
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
