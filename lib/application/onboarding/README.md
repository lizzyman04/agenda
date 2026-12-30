# application/onboarding

Introduces the app little by little (UX-13).

## Files

| File | Lines | Role |
|------|------:|------|
| `feature_intro_cubit.dart` | 115 | `FeatureIntroCubit` — whether an introduction is due (one every seven days), which feature is next, and the user's choice to switch them off |

What counts as used comes from the user's own data; the order and the choice of
the next feature are in `domain/onboarding/`. Nothing leaves the device.
