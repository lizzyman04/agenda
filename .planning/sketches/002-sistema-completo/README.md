---
sketch: 002
name: sistema-completo
question: "Does the chosen direction hold across every screen of the app?"
winner: "single design"
tags: [system, forms, finance, settings, lock, onboarding, dark-mode, text-scaling]
---

# Sketch 002: Sistema completo

## Design Question
Does the chosen direction (001, C with finance from B) hold across all of the app's screens, in light and dark, at 200% text and at 320 px?

## How to View
xdg-open .planning/sketches/002-sistema-completo/index.html

"Protótipo" is one navigable phone; "Todos os ecrãs" shows the 25 views together. PIN in the sketch: 1234.

There is one design, not variants: the user delegated the choice.

## Decisions
- **Tokens:** `../themes/agenda.css` is the source for the Flutter theme. `--pri` is a fill (#0366ff in both modes); `--acc` is the accent for text and icons on a surface.
- **Type:** Bricolage Grotesque for text, Geist Mono for amounts and times. Both must be bundled as assets.
- **Size is meaning:** big task = blue hero, medium = three colour blocks, small = pills. Shape morphs on completion.
- **Colour:** sun, mint and coral are decorative fills. In budgets, only the ok/warn/bad tokens carry status, always with a sentence beside them.
- **Navigation:** Hoje, Tarefas, Finanças. The six finance sub-tabs become one overview with pushed screens. Settings opens from Hoje.
- **Transaction form:** own keypad, always on screen; categories in one scrolling row.
- **Forms:** GTD guide first, less-used fields behind "Mais opções".
- **Large text:** grids collapse to one column and segmented controls wrap.
- **New features to scope:** appearance setting (light/dark), hide balances, Hoje screen.

## Not Drawn
Project screen, finance link sheet, goal link picker, editing for finance records, loading and load-failure states, backup import details, and the English UI.

All content is sample data.
