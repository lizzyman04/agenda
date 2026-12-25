---
sketch: 001
name: direcao-visual
question: "Which visual direction should the whole app follow?"
winner: "C"
tags: [direction, navigation, today, tasks, finance]
---

# Sketch 001: Direção visual

## Design Question
Which visual direction should the whole app follow, and does a three-tab structure with a joint Hoje screen work?

## How to View
xdg-open .planning/sketches/001-direcao-visual/index.html

## Variants
- **A: Calmo e editorial**: typography carries the hierarchy; almost no boxes; money is a sentence
- **B: Escuro premium**: dense grid, day timeline, monospaced figures
- **C: Vivo e expressivo**: block size equals task size; shapes morph on completion ★ winner
- **D: Vidro e profundidade**: translucent layers, central day ring, floating bar

## What to Look For
Complete a task, switch tabs, open each Tarefas view, add a task, and change mode. Judge each in both light and dark, and with empty data.

All content is sample data.

## Decision (2026-12-25)
The user delegated the choice ("Faz o que achar muito melhor"). Claude chose **C as the base, with B's treatment of money** (dense cards, monospaced figures, area chart, budget bars), and the three tabs Hoje, Tarefas, Finanças.

- C: the 1-3-5 method becomes the layout itself, which no generic planner has.
- B: figures are easier to compare in rows than in coloured columns.
- D was dropped because backdrop blur is costly on low-end Android; A because it makes the least of the 1-3-5 method.
