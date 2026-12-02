# Glyph allow-list

Measured from Departure Mono 1.500, the starting art font. If ui picks
another art font in Phase 3, ui measures it and replaces this list.
pnpm lint:ascii reads the same ranges.

## Allowed

| Group | Characters | Code points |
| --- | --- | --- |
| Printable ASCII | space to ~ | U+0020 to U+007E |
| Box drawing | all 128 | U+2500 to U+257F |
| Block elements | all 32 | U+2580 to U+259F |
| Arrows | ← ↑ → ↓ | U+2190, U+2191, U+2192, U+2193 |
| Middle dot | · | U+00B7 |
| Ellipsis | … | U+2026 |
| Black star | ★ | U+2605 |
| Four-pointed star | ✦ | U+2726 |
| Heart | ♥ | U+2665 |
| Eighth note | ♪ | U+266A |
| Beamed notes | ♫ | U+266B |

## Banned in drawings

| Characters | Reason |
| --- | --- |
| ▶ ● ◐ (U+25B6, U+25CF, U+25D0) | Missing from the font |
| Braille patterns, U+2800 to U+28FF | Missing from the font |
| ☕ (U+2615) | Missing from the font |
| Emoji, CJK text | Width not guaranteed. Fine in prose |
| Tab, U+0009 | Breaks the grid |
