---
name: ascii-design-system
description: Rules for creating or changing ASCII art, art components, animation frames, the mascot, the pointer and design tokens on this site. Use for any work in src/ascii/, any Ascii, Mascot or Arcade component, tokens.css, or when asked to draw, animate or restyle something.
---

# ASCII design system

## How to use this skill
- ui originates the design. The rules about grids, characters, files,
  accessibility, motion and hidden things keep drawings safe, and they stay.
- Values marked "starting" come from BLUEPRINT's ideas. After wobbblefoot
  approves ui's style guide in Phase 3, ui replaces them with the chosen
  design and logs the change in docs/DECISIONS.md.

## The grid
- Starting values: Departure Mono, one cell 7 by 14 px at 11 px (0.636 em
  wide); 11 px on phones and 16.5 or 22 px on desktop; wide art 72 columns
  at most, narrow art 36.
- Whatever the values: each drawing declares its columns and rows, art
  never goes below 11 px, and nothing scrolls sideways from 320 px up.
- Anything wider than the phone limit needs a hand-made narrow version.
- Never scale a wide drawing down to fit.

## Characters
- Always safe: printable ASCII, 0x20 to 0x7E.
- Also allowed, because the font contains them: box drawing U+2500 to U+257F,
  blocks U+2580 to U+259F, the four arrows, and the symbols listed in glyphs.md.
- Banned in art: emoji, CJK, braille, tabs, anything not in glyphs.md.

## Files
- src/ascii/NAME.wide.txt and src/ascii/NAME.narrow.txt
- Frames live in NAME.frames.txt, separated by a line containing only ===
- Every line in a drawing has the same length. Run pnpm lint:ascii.

## Using art
- Import as raw text and render through AsciiArt or AsciiAnim.
- Decorative art takes the decorative prop, which sets aria-hidden.
- Meaningful art takes a label prop, which sets role img with that label.
- Interactive art is a real button with a text name and a visible focus ring.
- Declare columns and rows so the box is reserved before fonts load.

## Colour
- Use only colours defined in tokens.css.
- The site is dark and black, white and grey first. A page must look
  finished in greyscale.
- Four accents are available: yellow, pink, blue and red. Use them only
  where they're needed.
- Starting roles: yellow for what responds, plus selection, post heading
  markers and quote bars, under about 5% of any screen; blue for links;
  pink for marked phrases, tags and game pickups; red for errors, game
  over, caught bugs, sound and the live dot.
- Any colour used as text passes 4.5 to 1. Starting floor for anything
  usable, hidden controls included: 3.8 to 1.
- Colour is never the only signal. Links are underlined, and states also
  change a character.

## Motion
- One text node per animation and one write per frame.
- 12 frames a second at most, and 8 to 10 for background fields.
- Loops of 12 to 36 frames. Grid at most 72x24 desktop, 36x18 phone.
- The first frame is static HTML. Animation is an extra on top.
- Pause when the tab is hidden, the drawing is off-screen, reduced motion
  is set or the motion switch is off.
- Nothing flashes more than three times a second.
- Prefer CSS transforms and stepped keyframes over script.

## The mascot
- One small original character with no name. ui designs it.
- Its expression sheet lives in src/ascii/mascot/. Starting list: neutral,
  blink, grin, surprised, sleepy, wince and shrug.
- It reacts to events. It never talks at length and never covers content.
- It appears in empty states and every error message, and wherever else
  ui's design puts it.
- wobbblefoot approves every drawing. Once approved, don't redesign it
  unprompted.

## Discoveries stay hidden
- Games, sound, bugs and the bonus page get no label, tooltip or hint.
- Their triggers are still real buttons, and each accessible name says what the button does.

## Never
- Never paste art into .astro markup.
- Never let a formatter touch src/ascii/.
- Never copy existing characters, logos, sprites, mazes or other people's art.
- Never add a colour, font or size that is not a token.

## Before finishing
- [ ] pnpm lint:ascii passes
- [ ] No sideways scroll at 320 px
- [ ] Screenshots at 360 and 1280 px sent to master for wobbblefoot
- [ ] Label or aria-hidden set correctly
- [ ] Reduced motion shows a static frame
