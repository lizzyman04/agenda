# Sketch Manifest

## Design Direction
Full redesign of AGENDA: a new visual system for every screen, in light and dark. The user asked for something very modern, elegant and refined, and picked four moods to compare: calm editorial, premium dark, vivid expressive, and glass. Decided on 2026-12-25: the brand blue (#0366ff) replaces the app's purple, and navigation may change.

Navigation (chosen with sketch 001): five tabs become three (Hoje, Tarefas, Finanças). Hoje joins the day's tasks with the balance and what is due. Eisenhower, 1-3-5 and GTD become views inside Tarefas.

## Constraints
- Flutter, offline: fonts must be bundled as assets, never fetched at runtime
- Light and dark; UI in PT-BR with EN; text scaling to 200%; 44 px minimum touch targets
- Backdrop blur is costly on low-end Android

## Reference Points
Things 3, Apple Notes, Linear, Revolut, Material 3 Expressive, Nubank, recent iOS (offered as mood examples, not supplied by the user)

## Sketches

| # | Name | Design Question | Winner | Tags |
|---|------|----------------|--------|------|
| 001 | direcao-visual | Which visual direction should the whole app follow? | **C**, with finance from B (delegated to Claude) | direction, navigation, today, tasks, finance |
| 002 | sistema-completo | Does the direction hold across every screen? | single design (delegated to Claude) | system, forms, finance, settings, lock, onboarding |
