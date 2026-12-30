# presentation/onboarding/intro

Introduces one unused feature at a time, at most once every seven days (UX-13).

## Files

| File | Lines | Role |
|------|------:|------|
| `feature_intro_gate.dart` | 91 | `FeatureIntroGate` — waits for a quiet moment over the shell, shows the introduction and acts on the answer |
| `feature_intro_sheet.dart` | 84 | `showFeatureIntro` — what the feature is for, with try it, later and stop showing these |
| `feature_intro_text.dart` | 70 | `featureIntroText` — icon, name and explanation of each feature |
| `feature_intro_open.dart` | 48 | `openFeature` — takes the user to where the feature is used |

Never over the lock, another screen or a quote of the day still to be shown.
Which feature is next is decided in `application/onboarding/`.
