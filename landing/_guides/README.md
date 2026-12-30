---
published: false
---

# Guides

One Markdown file per guide and language, shown at `/guide/`. To add a guide,
create both files; to change or remove one, edit or delete them. The list, the
order and the "next" link follow by themselves.

- `<name>.en.md` and `<name>.pt.md`, with the same `permalink` and `order`
- `order` goes in tens, so a new guide fits between two others
- Each `##` is a numbered step
- A `>` quote is the tip, at the end
- Pictures go in `assets/img/guide/<lang>/`, right under the heading of the step:
  `![What it shows](/agenda/assets/img/guide/pt/name.webp)`

```markdown
---
title: "First steps"
description: "One line for the list and for search engines."
lang: en
order: 10
permalink: /guide/first-steps/
---
```
