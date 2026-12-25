---
sketch: 001
name: agenda
question: "How does AGENDA look and work on every screen?"
winner: "single design"
tags: [system, today, tasks, finance, forms, settings, lock, onboarding, dark-mode, text-scaling]
---

# Sketch 001: AGENDA

The design of the app: 25 views in one navigable phone, in light and dark, PT-BR and EN, up to 200% text and down to 320 px.

## How to View

xdg-open .planning/sketches/001-agenda/index.html

Use the navigator, the options and previous/next to move around. Add `?view=all` to see every view together. The PIN is 1234.

## Decisions
- **Tokens:** `../themes/agenda.css` is the source for the Flutter theme. `--pri` is a fill (#0366ff in both modes); `--acc` is the accent for text and icons on a surface.
- **Type:** Bricolage Grotesque for text, Geist Mono for amounts and times. Both must be bundled as assets.
- **Size is meaning:** big task = blue hero, medium = three colour blocks, small = pills. Shape morphs on completion.
- **Colour:** sun, mint and coral are decorative fills. In budgets, only the ok/warn/bad tokens carry status, always with a sentence beside them.
- **Navigation:** Hoje, Tarefas, Finanças. The six finance sub-tabs become one overview with pushed screens. Settings opens from Hoje.
- **Transaction form:** own keypad, always on screen; categories in one scrolling row.
- **Forms:** GTD guide first, less-used fields behind "Mais opções".
- **Large text:** grids collapse to one column and segmented controls wrap.
- **Hoje:** balance and what is due today sit in one strip under the headline; the big task shows its time and subtask count; small tasks form an even two-column grid, done ones last. The whole day fits one 375 x 780 screen.
- **Matriz:** both axes are labelled, each quadrant has its own colour and a count, finished tasks collapse to a number. Tapping a quadrant opens it at full width with the other three as tiles. Tasks move by hold-and-drag or by the "Mover" button, with undo.
- **English:** `en.js` translates the screens; add `?lang=en`.

## Landing Page Copy
The site has a separate Demo page (`landing/demo/`) that frames `landing/assets/demo/`, a copy of this folder. It shows one screen at a time with the screen switcher; the all-screens view is not offered there on purpose. Change this folder first, then copy `app.css`, `app.js`, `data.js`, `en.js` and `screens.js` over. `index.html` there differs only in its stylesheet paths. Framed, the demo reports its page colour, mode and height to `landing/demo/index.html`, so there is no seam and no inner scroll.

## Not Drawn
Project screen, finance link sheet, goal link picker, editing for finance records, loading and load-failure states, and backup import details.

All content is sample data.
