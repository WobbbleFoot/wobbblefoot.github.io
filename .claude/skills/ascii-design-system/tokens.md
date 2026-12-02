# Tokens

These are BLUEPRINT's starting values. After wobbblefoot approves ui's
style guide in Phase 3, ui replaces this file with the approved tokens
and logs the change in docs/DECISIONS.md. src/styles/tokens.css is the
only place these values live in code.

## Colour, starting palette

Contrast ratios use the WCAG formula.

| Token | Hex | Starting use | On base | On surface |
| --- | --- | --- | --- | --- |
| --c-base | #0A0A0A | Page background | | |
| --c-surface | #161616 | Panels, code blocks | | |
| --c-text | #EDEDED | Body text, headings, art | 16.9 | 15.4 |
| --c-muted | #A3A3A3 | Dates, captions, secondary labels | 7.8 | 7.1 |
| --c-dim | #6E6E6E | Background art, hidden controls. Never body text | 3.8 | 3.5 |
| --c-line | #2A2A2A | Hairlines with no meaning | 1.3 | 1.2 |
| --c-yellow | #F6D04D | What responds, selection, heading markers, quote bars | 13.2 | 12.1 |
| --c-pink | #F0AABA | Marked phrases, tags, game pickups | 10.5 | 9.6 |
| --c-blue | #48669A | Art, borders, decoration. Not for text | 3.4 | 3.1 |
| --c-blue-text | #6281B6 | Links | 5.0 | 4.6 |
| --c-red | #D6404A | Live dot, caught bug, sound glyph | 4.4 | 4.0 |
| --c-red-text | #DA515A | Error and game-over text, bug counter | 5.0 | 4.6 |

Fixed: text passes 4.5 to 1, anything usable passes 3.8 to 1, a page
reads in greyscale, and colour is never the only signal.

## Type, starting idea

| Role | Font | Size |
| --- | --- | --- |
| Art, navigation, labels | Departure Mono 1.500 | 11 px phone; 16.5 or 22 px desktop |
| Prose | Atkinson Hyperlegible Next | 18 px, line height 1.6, 66-character measure |
| Code | Atkinson Hyperlegible Mono | |
| Display | Departure Mono | 22, 33 and 44 px |

Cell: one character wide, 14/11 of the font size tall.

## Motion, starting idea

Durations 200, 400, 600 and 1200 ms, one easing curve.
