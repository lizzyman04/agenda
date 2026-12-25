# Phase 6: Interface

Every screen takes the AGENDA design. The source is `.planning/sketches/001-agenda/`; its README holds the approved design decisions, and `themes/agenda.css` holds the tokens.

<decisions>

## Decisions

### Theme
- **D-01:** Colours, type and shapes come from `lib/config/theme/`. No widget names a colour value.
- **D-02:** `ColorScheme.primary` is the accent for text and icons (`--acc`). The brand blue as a fill (`--pri`) is `AgendaColors.fill`, because it is too dark for text on the dark page.
- **D-03:** Fonts are static files in `assets/fonts/`, with a separate cut for large sizes. Nothing is downloaded.
- **D-04:** Appearance is system, light or dark, in Settings > General. The default is system.

### Navigation
- **D-05:** Three tabs: Hoje, Tarefas, Finanças, plus the add button. Lista, Matriz, 1-3-5 and GTD are views inside Tarefas. Finance sections open from one overview.
- **D-06:** Settings opens from Hoje.
- **D-07:** Every notification tap still lands on the screen it names. The routing tests change only where a tab index did.

### Behaviour
- **D-08:** Hiding balances masks every amount on Hoje and Finanças, survives a restart, and is not a security feature: the PIN is.
- **D-09:** In the matrix a task moves by hold-and-drag or by "Mover", both with undo. The button is the accessible path, so neither is optional.
- **D-10:** The phase changes the interface. Rules, storage and the lock guarantees of Phase 5 stay as they are.

### Screens that are not in the sketch
- **D-11:** Project screen, finance link sheet, goal link picker, editing finance records, loading and error states and import details are built from the same parts: page title, cards, fields, pills, one main button. A new pattern needs a sketch first.

</decisions>

## Order of Work

| Plan | Delivers |
|------|----------|
| 06-01 | Theme, fonts, appearance setting |
| 06-02 | Three tabs, task views, finance overview, notification routing |
| 06-03 | Hoje, and hiding balances |
| 06-04 | Matriz with drag, "Mover" and undo |
| 06-05 | Task list, 1-3-5, GTD, detail, forms, project |
| 06-06 | Finance screens and forms |
| 06-07 | Settings, lock, welcome, notifications, backup |
| 06-08 | Whole-app check: 320 px, 200% text, touch targets, reduced motion, both languages |

Each plan leaves the app working and the full test suite passing.
