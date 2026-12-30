import 'package:agenda/application/onboarding/feature_intro_cubit.dart';
import 'package:agenda/domain/onboarding/app_feature.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFeatureIntroCubit extends MockCubit<bool>
    implements FeatureIntroCubit {}

/// Introductions switched on, with nothing due.
MockFeatureIntroCubit quietFeatureIntro() {
  registerFallbackValue(AppFeature.calendar);
  registerFallbackValue(DateTime(2026));
  final cubit = MockFeatureIntroCubit();
  when(() => cubit.state).thenReturn(true);
  when(() => cubit.isDue(any())).thenReturn(false);
  when(() => cubit.markOpened(any())).thenAnswer((_) async {});
  when(() => cubit.restart(any())).thenAnswer((_) async {});
  return cubit;
}
