// AppearanceCubit (UX-07): the default, the stored choice, and persistence.

import 'package:agenda/application/shared/appearance/appearance_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<AppearanceCubit> _cubit(Map<String, Object> stored) async {
  SharedPreferences.setMockInitialValues(stored);
  return AppearanceCubit(await SharedPreferences.getInstance());
}

void main() {
  const cases = <(Map<String, Object>, ThemeMode)>[
    ({}, ThemeMode.system),
    ({'appearance': 'light'}, ThemeMode.light),
    ({'appearance': 'dark'}, ThemeMode.dark),
    ({'appearance': 'system'}, ThemeMode.system),
    ({'appearance': 'neon'}, ThemeMode.system),
    ({'appearance': 7}, ThemeMode.system),
  ];
  for (final (stored, expected) in cases) {
    test('$stored starts as ${expected.name}', () async {
      expect((await _cubit(stored)).state, expected);
    });
  }

  test('a choice survives a restart', () async {
    final cubit = await _cubit({});
    await cubit.setMode(ThemeMode.dark);
    expect(cubit.state, ThemeMode.dark);
    final next = AppearanceCubit(await SharedPreferences.getInstance());
    expect(next.state, ThemeMode.dark);
  });
}
