---
paths:
  - "src/ascii/**"
  - "src/components/Ascii*.astro"
  - "src/components/Mascot.astro"
  - "src/components/Arcade.astro"
---
# ASCII files

- Spaces only. Never tabs.
- Keep trailing spaces. Every line in a drawing is the same length.
- Never run a formatter here. Never re-wrap or re-indent.
- Use only characters on the allow-list in the ascii-design-system skill.
- Keep to the column limits in the ascii-design-system skill.
- Change one drawing per commit, then run pnpm lint:ascii.
- Drawings are imported as raw text. Never paste art into .astro markup.
- Never redraw the mascot or a bug unless asked.
