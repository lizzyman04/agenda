---
sketch: 002
name: sistema-completo
question: "Does the chosen direction hold across every screen of the app?"
winner: "single design (approved by the user 2026-12-25)"
tags: [system, forms, finance, settings, lock, onboarding, dark-mode, text-scaling]
---

# Sketch 002: Sistema completo

## Design Question
Does the chosen direction (001, C with finance from B) hold across all of the app's screens, in light and dark, at 200% text and at 320 px?

## How to View
xdg-open .planning/sketches/002-sistema-completo/index.html

One navigable phone with a screen navigator, options (mode, data, width, text) and previous/next. The page behind it takes its colour and light/dark mode from the screen on show. Add `?view=all` to see the 25 views together. PIN in the sketch: 1234.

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
- **Hoje (revised after approval):** balance and what is due today sit in one strip under the headline; the big task shows its time and subtask count; small tasks form an even two-column grid, done ones last. The whole day fits one 375 x 780 screen.
- **Matriz (revised after approval):** both axes are labelled, each quadrant has its own colour and a count, finished tasks collapse to a number. Tapping a quadrant opens it at full width with the other three as tiles. Tasks move by hold-and-drag or by the "Mover" button, with undo.
- **New features to scope:** appearance setting (light/dark), hide balances, Hoje screen, moving tasks between quadrants.
- **English:** `en.js` translates the screens; add `?lang=en`.

## Landing Page Copy
The site has a separate Demo page (`landing/demo/`) that frames `landing/assets/demo/`, a copy of this sketch. It shows one screen at a time with the screen switcher; the all-screens view is not offered there on purpose (user, 2026-12-25). Change this folder first, then copy `app.css`, `app.js`, `data.js`, `en.js` and `screens.js` over. `index.html` there differs only in its stylesheet paths. Framed, the demo reports its page colour, mode and height to `landing/demo/index.html`, so there is no seam and no inner scroll.

## Not Drawn
Project screen, finance link sheet, goal link picker, editing for finance records, loading and load-failure states, and backup import details.

All content is sample data.
