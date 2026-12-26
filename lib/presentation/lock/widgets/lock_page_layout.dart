import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// What is asked at the top of the page and the keypad at the bottom, within
/// reach of the thumb. It scrolls when both do not fit.
class LockPageLayout extends StatelessWidget {
  const LockPageLayout({required this.top, required this.bottom, super.key});

  final List<Widget> top;
  final List<Widget> bottom;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: SafeArea(
      child: LayoutBuilder(
        builder:
            (context, box) => SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: box.maxHeight,
                    maxWidth: 420,
                  ),
                  child: Padding(
                    // On a short screen every key must still fit.
                    padding: EdgeInsets.fromLTRB(
                      26,
                      box.maxHeight < 560 ? 4 : 24,
                      26,
                      box.maxHeight < 560 ? 8 : 16,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: top,
                        ),
                        Column(children: bottom),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      ),
    ),
  );
}
