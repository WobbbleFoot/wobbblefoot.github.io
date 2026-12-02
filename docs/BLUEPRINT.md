# WobbbleFoot V2 blueprint

Research and design for V2 of wobbblefoot's personal site, 30 November 2026. BUILD_PLAN.md turns it into phases, and AGENT_TEAM.md sets up the agents that build it. Nothing has been built or changed yet. The research only read the V1 repository.

## Summary

V2 is a static Astro 7 site with hand-written CSS, published by GitHub Actions from a new `wobbblefoot.github.io` repository. That gives a root URL with no base-path bugs, no backend and no login.

The site is drawn in ASCII, dark and mostly black and white. The starting design idea is a "night zine" with an animated ASCII hero and a blog that reads like a small publication. Its homepage sections are framed as call-stack frames, which turns the old tagline "Permanently in a Call Stack" into the layout. A projects area is ready for future entries. The night zine is where ui, the team's designer, starts, not where it has to end. "What is fixed and what is an idea" says which parts are open.

### The four priorities, weighted equally

| Priority | How the plan delivers it | Target to measure |
| --- | --- | --- |
| Speed | Static HTML, about 70 KB of self-hosted fonts, under 15 KB of JavaScript up front. Games load only when played. No third-party requests | LCP under 1.8 s and CLS under 0.05 on Lighthouse's mobile profile; home page under 250 KB uncompressed |
| Security | No server, database, login or forms. Only wobbblefoot's GitHub account can publish. Strict content security policy, pinned Actions, a cooldown on new packages | Zero third-party origins; no inline-script allowance in the policy; every Action pinned to a commit SHA |
| Fun | For everyone: quiet animated ASCII on every page, a small mascot with several expressions and a fast intro. For people who go looking: three hidden games, a bug hunt, synthesised music, a hidden command line, a line that knows the visitor's local time, and a trail of clues | Every page has one moving element and one secret |
| Usability | Plain links. Typing is only ever a hidden extra. Four nav items that fit a phone without a menu. A proper reading typeface. One switch that pauses all motion | WCAG 2.2 AA; zero axe violations; no sideways page scroll from 320 px up |

### Main findings

- **The current site.** The content and voice are worth keeping, and the build is not. It carries 10.4 MB of images to use 1.2 MB and loads an unused Bootstrap script. Every image is third-party anime art.
- **Framework.** Astro 7.4 wins both scoring models, with 8.5 of 10 on the equal weights and 8.9 on the brief's weights. Hugo comes second at 8.0, because a single binary has the smallest supply chain.
- **Address.** A root user site removes the most common cause of GitHub Pages bugs. The old address can redirect or stay online as a "V1 museum".
- **Headers.** GitHub Pages cannot send custom security headers. The policy has to go in a `meta` tag, which Astro generates with script hashes.
- **ASCII on phones.** Art needs two hand-made sizes, about 72 columns for desktop and 36 for phones. Measured: a 360 px phone fits 39 characters at 14 px.
- **Fonts.** The font choice decides whether drawings render correctly. Of eleven fonts measured, only Departure Mono and Commit Mono carry box-drawing glyphs in a single standard web file.
- **Animation.** Animation is cheap enough if each piece is one text node, updated 8 to 12 times a second and paused off-screen. Anything that moves for more than five seconds needs a visible pause control.
- **Tooling.** The most useful Claude Code add-on is the official Astro Docs server. Astro 7, released in June 2026, changed its compiler and Markdown pipeline, so model memory of older versions is unreliable.

### What needs a prototype first

- Departure Mono at 11 px and 16.5 px on a low-density screen.
- The content security policy together with syntax-highlighted code blocks.
- The cost of the hero animation on a mid-range phone.

### What is fixed and what is an idea

On 2 December 2026 wobbblefoot asked that the plan keep design decisions at the level of ideas, so that ui, the team's designer, originates the ASCII site itself. The palette values, fonts, wireframes, motion table, art sizes, the mascot's look, the game themes and the names of things in this document are starting ideas. ui may keep, change or replace any of them and proposes its own directions in Phase 3. wobbblefoot approves the result at each visual sign-off.

These stay fixed, because they come from wobbblefoot's brief, from measurement or from the four priorities:

- **ASCII is the idea.** Art, animation and the games are real text, not images or canvas.
- **Dark, mostly black and white, with a few highlights.** Four accents are available: yellow, pink, blue and red. ui uses them only where they're needed. No light theme at launch.
- **The features wobbblefoot chose:**
  - home, blog, projects and about, plus a links page;
  - three hidden games, the bug hunt, synthesised sound that stays off until a click, the hidden command line, the delayed visitor line, the mystery trail and the bonus page;
  - a small original mascot with no name;
  - a short intro, once per visit.

  How each one looks and feels is ui's call.
- **The targets.** The speed budgets, the security policy, WCAG 2.2 AA, the motion rules and plain-link navigation.
- **Readable prose.** Posts use a proportional reading face, about 66 characters a line, with nothing moving or glowing over the text.
- **Grid integrity.** Drawings never shear or shrink below legibility, and nothing scrolls sideways from 320 px up. Art uses only glyphs its font contains.
- **Original work and wobbblefoot's words.** No copied characters, games, mazes or art, and no invented facts, posts or copy.
- **Hidden things stay hidden, and pages work without JavaScript.**

## Audit of the current site

The live site and the repository match. There is one hand-written page, one stylesheet and 10.4 MB of images, of which the page uses 1.2 MB. The voice, content and links are worth keeping, and nothing in the build is.

The audit used a read-only clone at commit `e03fada` (18 March 2026, 14 commits since 25 February 2025) and the published page.

### Verified structure

| Path | Size | Notes |
| --- | --- | --- |
| `index.html` | 19.6 KB | Single page, 273 lines, mostly inline icon SVG |
| `styles.css` | 3.4 KB | Overrides on top of Bootstrap |
| `image-assets/` | 10.4 MB, 14 files | 6 files referenced by the page |
| `README.md` | 93 bytes | Two lines |
| `LICENSE` | 35 KB | GPL-3.0 |

This matches the tree in wobbblefoot's brief. The repository has no `package.json`, no build step, no workflow file and a single `main` branch, so Pages most likely publishes straight from the branch. The Pages settings were not visible from outside.

### External dependencies

| Dependency | How it loads | Finding |
| --- | --- | --- |
| Bootstrap 5.3.3 CSS | jsDelivr, with an SRI hash | Used for grid, spacing and the dark theme |
| Bootstrap 5.3.3 JS bundle | jsDelivr, with an SRI hash | Loaded but unused: no component on the page needs it |
| Google Fonts | Two stylesheet requests | PT Sans in four styles; Creepster for a single word |
| Canva embed | Third-party iframe | The whole hero depends on a frame the site does not control |
| Bootstrap Icons | Inline SVG | Ten icons pasted into the markup |
| Uiverse.io and GeeksForGeeks snippets | Copied CSS | Shine button and a WebKit-only scrollbar |

### Content to carry forward

- Greeting and taglines: "Hey There", "Turning Coffee into Bugs since 2020.", "Currently in College, Permanently in a Call Stack."
- The quote, signed "Me": "I chose to program not because it was easy, but because I thought it was easy."
- Interests: Music & Games; Manga & Anime; Squashing Bugs.
- Contact line: "Quick response not guarenteed, I don't use them often...". Fix the spelling of "guaranteed".
- Links: GitHub, LinkedIn, Stack Overflow, X and Instagram, plus the Monkeytype badge in the footer with its hidden tooltip "Oh, You found me!".
- Hidden personality: the source comment "done in one night, it's 4am what am i doing with my life" and the unused hero image's subtitle "An Unemployed Programmer".

"Currently in College" will go out of date. Keeping the taglines in one data file makes changing it a one-line edit.

### Assets

Every raster image is artwork of anime characters, and the repository has no licence information for them. The GPL-3.0 file cannot grant rights to artwork wobbblefoot did not make, and two file names point to Reddit as the source.

| Asset | Size | On the page? | Recommendation |
| --- | --- | --- | --- |
| `ryo-yamada-thumbs-up.webp` | 31 KB | Yes, intro block | Remove |
| `manga-card-format.jpg`, `music-card-format.jpg`, `programming-format.png` | 512 KB | Yes, interest cards | Remove; replace with original ASCII motifs |
| `ryo-pfp-reddit-modified.png` | 642 KB | Yes, as the favicon | Replace with a tiny original SVG favicon |
| `Monke-2.svg` | 0.8 KB | Yes, footer | Keep the link; redraw as text or check Monkeytype's logo terms |
| `ryo-yamada-thumbs-up.gif` | 4.0 MB | No | Remove |
| Two `WobbbleFoot-Website-Hero-Image` PNGs | 4.1 MB | No; one sits in an HTML comment | Remove; keep the subtitle text if wobbblefoot still likes it |
| `manga-card.jpg`, `music-card.jpg`, `programming.png`, `ryo-pfp-reddit-edit-3.png`, `Monke.svg` | 1.1 MB | No | Remove |

### Problems found in the markup

| Finding | Evidence | Impact |
| --- | --- | --- |
| Icon-only links have no accessible name | Five social links and the first nav link contain only an SVG | Screen readers announce "link" with no destination |
| Interest images and headings look swapped | The manga image sits beside "Music & Games"; the bass-guitar image beside "Manga & Anime" | Confusing; alt text is file-name slugs |
| Weak landmarks and headings | Two `h1` elements; no `main` or `nav`; header and footer wrapped in `section` | Poor page outline for assistive tech and search |
| No metadata | Only a title and a viewport tag | No description, canonical URL or share preview |
| Unofficial streaming link | "Watch BTR!" points to anikai.to | Not a licensed distributor as far as the audit could tell; such sites often carry aggressive ads |
| Endless animation with no motion guard | `.btn-shine` loops forever | Ignores `prefers-reduced-motion` |
| Small defects | `border-radius: 30pxpx`; the X link uses the old Twitter bird; scrollbar styling is WebKit-only | Cosmetic |

The audit read the markup and CSS but did not test the page on devices. The three-column interests row, with floated images at 60% width, is likely cramped on phones.

### What happens to each part

| Action | Items |
| --- | --- |
| Preserve | Voice, taglines, quote, interests, six contact links, the hidden Monkeytype reward, `rel="noopener noreferrer"` on external links, GitHub Pages hosting |
| Redesign | All layout and visuals, navigation, interests presentation, contact panel |
| Replace | Bootstrap with hand-written CSS; the Google Fonts CDN with self-hosted fonts; the Canva hero with an original animated ASCII hero; icons with text labels; anime images with original ASCII art |
| Remove | Bootstrap JS, the eight unused images (9.2 MB), Creepster, copied snippets, the "Watch BTR!" button, the Bocchi nav slot, the tech-stack list, which wobbblefoot cut on 30 Nov |
| Investigate | Licence for V2, covered under "Privacy and licences"; which social links stay public; whether "An Unemployed Programmer" stays |

## Design research and concepts

The starting idea is a hybrid called "Night Zine". It takes the editorial structure of a zine, a dark and mostly black-and-white palette with one or two highlights, and the hidden discoveries of an indie-web homepage. It scores 8.4 of 10, against 7.0 to 7.5 for the three pure directions. Its accents changed after scoring, to the four colours under "A starting palette, with computed contrast". Everything in this section is material for ui to work from, not a specification.

### What the reference sites teach

Each page's text was fetched on 30 November 2026. No rendered screenshots were checked, so visual claims rest on the markup, the site's own words, or the third-party analysis named below.

**[The Monospace Web](https://owickstrom.github.io/the-monospace-web)**, by Oskar Wickström, MIT licence. The whole page snaps to a character grid, and its width shrinks in character-sized steps. Tables, forms and box diagrams sit on the grid. His [write-up](https://wickstrom.tech/2024-09-26-how-i-built-the-monospace-web.html) keeps the line height in one variable. Worth adapting: cell-based spacing tokens and stepwise responsive width. Not worth copying: monospace for long reading, or his stylesheet as a whole.

**[Departure Mono specimen](https://departuremono.com/)**, by Helena Zhang. The page is ASCII-styled itself, with a flight-board table, instrument readouts and shading characters. Running text is set at 16.5 px. Worth adapting: a pixel face as the identity, and small "instrument" panels. Not worth copying: the departures-board theme.

**[Ghostty](https://ghostty.org/)**. The page loads, but the fetch returned only metadata. A [third-party extraction](https://github.com/CommunityPokeOrg/ghostty-ascii-animation) reports 235 frames of 100×41 characters, one accent colour, a static first frame under reduced motion, and a pause when the window loses focus. Worth adapting: a player for pre-drawn frames with exactly those safety behaviours. Not worth copying: their frames or logo, or that frame count, which is about 960 KB of raw text.

**[ASCII Play](https://play.ertdfgcvb.xyz/abc.html)**, by Andreas Gysin. It describes itself as a browser live-code environment with text-only output, and its core is [open source](https://github.com/ertdfgcvb/play.core) under Apache-2.0. The direct fetch of the home page failed. Worth adapting: procedural animation, where a function picks a character for each cell from its position and the time. Not worth copying: its demo programs or interface.

**[tonsky.me](https://tonsky.me/)**, by Nikita Prokopov. A single column, five nav links, posts grouped by year with month and day, a signature yellow (`#FDDB29`) and a fixed 640 px viewport. Worth adapting: the year-grouped archive and one colour choice that everyone remembers. Not worth copying: the fixed viewport, which fights phone zoom.

**[Lynn Fisher](https://lynnandtonic.com/)**. Six numbered nav links, including Archive and RSS, and a "v. XIX" version label. Worth adapting: version the site and keep old versions online. Not worth copying: the work of a full redesign every year.

**[Low-tech Magazine, solar edition](https://solar.lowtechmagazine.com/about/the-solar-website/)**. A static generator, dithered images about ten times lighter, no custom font, and an average page under 0.5 MB. The background shows the battery charge. Worth adapting: constraint as the look, and a real site statistic shown as decoration. Not worth copying: dropping custom fonts, since ASCII art needs a known font.

**[Hundred Rabbits](https://100r.co/site/home.html)**. Each nav link pairs a small rabbit drawing with a label. The site has a monthly log, recurring hand-drawn characters, an explicit content licence and RSS. Worth adapting: a mascot that recurs in navigation and headers, and a stated licence. Not worth copying: the sprawl of a wiki.

**[MelonLand](https://melonland.net/)**. It calls itself an arts project celebrating homepages, with magenta and teal theme colours and a shared navigation widget. Little page text could be retrieved. Worth adapting: indie-web membership, with a badge row and a links page later. Not worth copying: its zoomed-out fixed layout.

**[512KB Club](https://512kb.club/)**. Members keep total uncompressed page resources under 512 KB, with tiers at 100, 250 and 512 KB. Worth adapting: a public weight budget shown as a badge. V2 targets the 250 KB tier.

### Direction A: Phosphor Arcade, a playful retro terminal

- **Mood.** A friendly machine left on overnight, closer to an arcade than a server room.
- **Palette.** The set from wobbblefoot's brief: near-black, off-white, lime and pink.
- **Type.** A pixel mono for all interface text, and a reading face for posts.
- **Layout.** One centred column of framed panels with status lines.
- **ASCII.** Box-drawn panels, block shading, boot-log jokes.
- **Interactions.** A blinking cursor, headings that type themselves on, and an optional CRT flicker.
- **Blog.** Posts listed like log files.
- **Phones.** The easiest of the three, because panels stack.
- **Risk.** It is the most common look on developer sites, and it slides easily into the green hacker dashboard that the brief rules out.

### Direction B: Paper Zine, an ASCII editorial

- **Mood.** A photocopied zine made by one person, with issue numbers.
- **Palette.** Paper `#F4EFE4`, ink `#1B1D1C`, spot magenta `#A3246F` and green `#2F6B1F`. Lime only as a highlighter.
- **Type.** Large pixel display headings, a proportional body and mono margin notes.
- **Layout.** An asymmetric grid, pull-quotes, and ASCII rules as structure.
- **ASCII.** Line-art illustration, drawn mastheads and hand-made frames.
- **Interactions.** Few. Page-turn transitions and rubber-stamp marks.
- **Blog.** The strongest of the three, with the archive as a contents page.
- **Phones.** The asymmetry collapses to one column and loses some of its charm.
- **Risk.** It moves the least, and a light page works against the retro-computing mood.

### Direction C: Tilde Town, an indie-web playground

- **Mood.** A 2003 homepage that never closed.
- **Palette.** A dark base with four accents: lime, pink, cyan `#7FE3F0` and amber `#FFC857`.
- **Type.** Mixed sizes, a pixel display face and deliberate clutter.
- **Layout.** Overlapping ASCII "windows" on a loose grid.
- **ASCII.** Critters everywhere, text-drawn badges and a ticker that can be paused.
- **Interactions.** The most discoveries per page.
- **Blog.** It feels like a diary, and reading suffers unless articles are calmer.
- **Phones.** The hardest of the three, because clutter does not fit 36 columns.
- **Risk.** Readability, accessibility, and the upkeep of many one-off pieces.

### Direction D: Night Zine, the starting idea

- **Structure.** The tagline "Permanently in a Call Stack" becomes the layout. Each homepage section is a stack frame with a debugger-style rule, such as `#1 interests ()`. The footer reads `return 0;`.
- **Hero.** A wobbling wordmark beside a framed terminal display. The display idles with ASCII animation. Its blinking cursor is the hidden way into three games: Snake, a maze chase and a rock shooter.
- **Mascot.** A small original character with no name and a handful of expressions. It reacts now and then with a blink, a grin, or a wince when a game is lost.
- **Bug hunt.** "Squashing Bugs" is one of wobbblefoot's listed interests. Seven ASCII bugs hide across the site, a counter tracks them, and finding all seven reveals a bonus page.
- **Music.** Guitar-tab dividers that play when clicked, synthesised in the browser.
- **Blog.** A small publication with numbered issues. "The Wobbble Log" is a working title.
- **Themes.** Dark and mostly black and white. Yellow is the signature highlight, with blue links, pink marks and red for errors, bugs and sound. There is no light theme at launch.
- **Navigation.** The prompt-style brand plus four plain links. Nothing is typed.

Three layers keep the fun from being pushed at anyone:

1. **Content**, for everyone: pages, blog, projects.
2. **Ambient life**, for everyone, kept quiet: gentle motion, the mascot's expressions, the pointer.
3. **Discoveries**, for people who go looking: games, sound, the bug hunt and the bonus page. None of these is labelled or announced on the page.

### Scores

These scores are judgements, not measurements. Each criterion from the brief counts equally.

| Criterion | A: Arcade | B: Paper | C: Tilde | D: Night Zine |
| --- | --- | --- | --- | --- |
| Fun and entertainment | 7 | 6 | 9 | 8 |
| Personality and originality | 6 | 8 | 8 | 9 |
| Visual memorability | 6 | 8 | 8 | 9 |
| Desire to explore | 6 | 6 | 9 | 8 |
| Interaction quality | 7 | 6 | 8 | 8 |
| Readability and usability | 8 | 9 | 6 | 9 |
| Mobile suitability | 8 | 7 | 6 | 8 |
| Accessibility | 8 | 9 | 6 | 8 |
| **Mean** | **7.0** | **7.4** | **7.5** | **8.4** |

C has the most fun and the most friction. B is the easiest to read and moves the least. D keeps C's discoveries inside B's calm structure.

### A starting palette, with computed contrast

Ratios use the WCAG formula. AA needs 4.5 for body text, and 3.0 for large text and interface parts. The thresholds are fixed. The values and their roles are where ui starts.

| Token | Hex | Use | On base `#0A0A0A` | On surface `#161616` |
| --- | --- | --- | --- | --- |
| text | `#EDEDED` | Body text, headings, art | 16.9 | 15.4 |
| muted | `#A3A3A3` | Dates, captions, secondary labels | 7.8 | 7.1 |
| dim | `#6E6E6E` | Background art and hidden controls. Never body text | 3.8 | 3.5 |
| line | `#2A2A2A` | Hairlines and panel edges that carry no meaning | 1.3 | 1.2 |
| yellow, the signature | `#F6D04D`, provisional | Hover and focus, the cursor, the waterline, text selection, post heading markers, quote bars | 13.2 | 12.1 |
| pink | `#F0AABA`, provisional | Background of marked phrases in posts, with base-coloured text; tags; a game's pickups | 10.5 | 9.6 |
| blue | `#48669A`, provisional | Art, borders and decoration only. Too dark for text | 3.4 | 3.1 |
| blue-text | `#6281B6` | Links | 5.0 | 4.6 |
| red | `#D6404A`, provisional | Dots, art and flashes: the live dot, a caught bug, the sound glyph | 4.4 | 4.0 |
| red-text | `#DA515A` | Error and game-over text, the bug counter | 5.0 | 4.6 |

Dark text on yellow, the selection style, is 13.2 to 1. Dark text on pink, the marked-phrase style, is 10.5 to 1.

wobbblefoot asked for a mostly dark, black-and-white site with a few highlights. On 30 November 2026 wobbblefoot chose four accents: yellow, pink, blue and red. The values are provisional. Phase 3 confirms all four and records the final values in `docs/DECISIONS.md`. Where an exact colour fails AA as text, a separate text token keeps its hue and raises only its lightness. The brief's lime, pink, green-tinted greys and warm off-white give way to these accents and neutral greys. The starting colour rules follow. The greyscale rule, the contrast floors and "colour is never the only signal" are fixed. The roles are ideas:

- Black, white and greys carry every layout. Each page should still look finished in a greyscale screenshot.
- Yellow is the signature. It marks what responds or moves the visitor forward, plus selected text, post heading markers and quote bars. Heading text itself stays white. Yellow covers less than about 5% of any screen.
- Blue, pink and red follow content, so they don't count against that budget. Blue is for links. Pink is for marked phrases, tags and game pickups. Red is for errors, game over, caught bugs, sound and the live dot.
- Links are blue and underlined, and turn yellow on hover and focus, so colour is never the only signal.
- The dim grey, at 3.8 to 1, is the lowest contrast allowed for anything a visitor can use, hidden controls included.
- A light theme is out of scope for launch. The token file leaves room to add one later.

### Typography, measured

Each font's web files were downloaded and their tables read. Sizes are for Latin WOFF2 files. These are measured candidates for ui to pick from or replace. The fixed parts are the font budget, a proportional reading face for prose, and an art font that contains every glyph the art uses.

| Role | Font | Licence | Measured | Why |
| --- | --- | --- | --- | --- |
| ASCII art, navigation, labels, display headings | [Departure Mono](https://departuremono.com/) 1.500 | SIL OFL 1.1 | 22.0 KB; character width 0.636 em; all 128 box-drawing and 32 block glyphs; has ♪ ♫, arrows, shading | A pixel face with a complete art glyph set in one small file |
| Long-form prose | [Atkinson Hyperlegible Next](https://fontsource.org/fonts/atkinson-hyperlegible-next/about) | SIL OFL 1.1 | 11.8 KB regular, 12.4 KB bold, 13.8 KB italic | Designed for legibility; tiny |
| Code blocks | [Atkinson Hyperlegible Mono](https://fontsource.org/fonts/atkinson-hyperlegible-mono/about) | SIL OFL 1.1 | 9.8 KB; width 0.632 em; no box-drawing | Matches the prose face |

The five files total 69.8 KB.

Fallbacks if the prototype fails:

- **Commit Mono** (47.0 KB, width 0.600 em, 127 of 128 box-drawing glyphs), if pixel type reads poorly.
- **iA Writer Quattro** (43.4 KB per style), for a body that looks typewritten.
- **JetBrains Mono, IBM Plex Mono and Space Mono** are ruled out. Their Fontsource files contain no box-drawing glyphs in any subset. Geist Mono and Cascadia Code keep them in a separate symbols file.

That last point matters because of how browsers fill gaps. When a font lacks a character, the browser takes it from another font with a different width, and the drawing shears. So the site vendors the full Departure Mono file and restricts art to characters it contains.

Type rules:

- Prose at 18 px with 1.6 line height, capped near 66 characters per line.
- Art at 11 px on phones, where Departure Mono is pixel-exact, and 16.5 or 22 px on desktop.
- Ligatures off in every monospace context.
- No emoji or Japanese text inside drawings, because their widths are unpredictable. They are fine in prose.
- The OFL licence texts ship with the fonts, and the colophon page credits them.

### A retro pointer

One idea: the mouse pointer becomes an original pixel-art set, drawn for this site and not copied from an old operating system. ui decides whether the site has one.

| Pointer | Where it shows | Note |
| --- | --- | --- |
| Arrow | Everywhere by default | A 32 by 32 px image with its hotspot at the tip |
| Hand | Links and buttons | Keeps the familiar sign that something can be clicked |
| I-beam | Over text | Selecting text still works the usual way |
| Crosshair | Inside a running game only | Optional |

If the site has a custom pointer, these rules apply:

- Plain CSS only, `cursor: url(...)` with a system fallback. A scripted element that follows the mouse lags and breaks assistive tools, so the site never uses one.
- Conventional shapes. A novelty shape that hides what can be clicked would cost usability.
- A light fill with a dark outline, so it shows on any background.
- Under 1 KB per image, served from the site itself.
- The system pointer returns in forced-colours mode, because some people depend on an enlarged or recoloured one.
- Phones show no pointer, so they download nothing for it.
- The text caret and the terminal's block cursor use the same yellow.

## ASCII wireframes

These wireframes are one way to lay the pages out, drawn mainly to test the column limits. ui may compose the pages differently. Desktop frames are 72 characters wide and phone frames are 36, and a script checked both widths.

### Homepage, desktop

```text
+----------------------------------------------------------------------+
| wobbblefoot@internet:~$ _               home  blog  projects  about  |
+----------------------------------------------------------------------+
| HERO (animated; first frame is plain HTML text)                      |
|                                                                      |
|  W O B B B L E F O O T      big ASCII wordmark, up to 68 columns;    |
|                             the three Bs wobble on a sine wave       |
|                                                                      |
|  Turning coffee into bugs since 2020.     .-[ terminal ]---------.   |
|  Currently in college,                    | idle: ASCII animation |  |
|  permanently in a call stack.             |  . . . @ . . . &      |  |
|                                           |                       |  |
|  [ read the blog ]  [ see projects ]      | > _                   |  |
|                                           |  (the cursor is a     |  |
|                                           |   quiet way in)       |  |
|                                           '-----------------------'  |
|  (o_o)  coffee: CRITICALLY LOW                          [motion: on] |
|   ^ mascot: blinks, grins, glances toward a secret when idle         |
+-- #0  about () at wobbblefoot.c -------------------------------------+
|  Short intro in wobbblefoot's words.                                 |
|  Pull-quote: "...because I thought it was easy."                     |
+-- #1  interests () --------------------------------------------------+
|  [ music & games ]    [ manga & anime ]    [ squashing bugs ]        |
|  eq bars pulse        pages flip           a bug crawls              |
+-- #2  blog () -------------------------------------------------------+
|  2026-12-01  Post title placeholder ............ 4 min   #notes      |
|  (empty state until real posts exist)        [ all posts -> ]        |
+-- #3  projects () ---------------------------------------------------+
|  section and nav link appear when the first project file exists      |
+-- #4  contact () ----------------------------------------------------+
|  "Quick response not guaranteed, I don't use them often..."          |
|  github   linkedin   stack overflow   x   instagram    (ext ->)      |
+----------------------------------------------------------------------+
| return 0;    rss   colophon   v1 archive   replay intro              |
| dim and unlabelled down here: a tab divider, a note glyph, one bug   |
+----------------------------------------------------------------------+
```

Each rule such as `#1  interests ()` is a section heading styled as a stack frame. Screen readers get a normal `h2`.

Nothing on this page advertises the games, the sound or the bug hunt. The only ways in are the terminal's cursor, the dim glyphs in the footer and the bugs themselves. The motion switch stays visible because it is an accessibility control.

### Homepage, phone

```text
+----------------------------------+
| wobbblefoot@internet:~$ _        |
| home  blog  projects  about      |
+----------------------------------+
| WOBBBLE     two-line wordmark,   |
| FOOT        drawn for 32 columns |
|                                  |
| Turning coffee into bugs         |
| since 2020.                      |
| Currently in college,            |
| permanently in a call stack.     |
|                                  |
| .-[ terminal ]---------------.   |
| | idle: ASCII animation      |   |
| |  . . . @ . . . &           |   |
| | > _  (cursor: quiet way in)|   |
| '----------------------------'   |
| a touch pad shows only in-game:  |
|       [^]                        |
|    [<][v][>]      [fire]         |
|                                  |
| [ read the blog ]                |
| [ see projects  ]                |
+-- #0 about () -------------------+
| intro + pull-quote               |
+-- #1 interests () ---------------+
| music & games     ~ eq bars      |
| manga & anime     ~ page flip    |
| squashing bugs    ~ tap the bug  |
+-- #2 blog () --------------------+
| 2026-12-01               4 min   |
| Post title placeholder           |
| [ all posts -> ]                 |
+-- #4 contact () -----------------+
| github  linkedin  so  x  ig      |
+----------------------------------+
| return 0;  rss  colophon  intro  |
| (o_o)             [motion: on]   |
| dim: a note glyph, one bug       |
+----------------------------------+
```

Four nav items fit in one row, so the header needs no hamburger menu and no script. While a game runs, a touch pad appears under the terminal display. The face in the status line is a stand-in for the mascot, whose final art is still to be drawn.

### Blog archive, desktop

```text
+----------------------------------------------------------------------+
| wobbblefoot@internet:~$ _               home  blog  projects  about  |
+----------------------------------------------------------------------+
| THE WOBBBLE LOG         ASCII masthead | 3 issues | rss              |
| an irregular zine about code, bugs and whatever else                 |
|                                                                      |
| filter:  [all]  [programming]  [notes]  [music]                      |
|                                                                      |
| 2026 --------------------------------------------------------------- |
| No.003  Dec 14   Post title placeholder ............ 6 min  #notes   |
|                  One-line description from front matter.             |
| No.002  Dec 07   Post title placeholder ............ 3 min  #c       |
|                  One-line description from front matter.             |
| No.001  Dec 01   Post title placeholder ............ 4 min  #meta    |
|                  One-line description from front matter.             |
|                                                                      |
| EMPTY STATE AT LAUNCH                                                |
|    .-----------------------------.                                   |
|    |  0 posts. Still compiling.  |    mascot idles beside the box    |
|    '-----------------------------'                                   |
+----------------------------------------------------------------------+
| return 0;    rss   colophon   v1 archive       e|--0--3--5--3--|     |
+----------------------------------------------------------------------+
```

Titles and dates here are placeholders. No agent invents posts, so the empty state ships until wobbblefoot writes one.

### Blog archive, phone

```text
+----------------------------------+
| wobbblefoot@internet:~$ _        |
| home  blog  projects  about      |
+----------------------------------+
| THE WOBBBLE LOG                  |
| 3 issues | rss                   |
|                                  |
| [all] [notes] [c] [music]        |
|                                  |
| 2026 --------------------------  |
| No.003  Dec 14          6 min    |
| Post title placeholder           |
| One-line description.            |
| #notes                           |
|                                  |
| No.002  Dec 07          3 min    |
| Post title placeholder           |
| One-line description.            |
| #c                               |
+----------------------------------+
| return 0;   rss   colophon       |
+----------------------------------+
```

### Article, desktop

```text
+----------------------------------------------------------------------+
| wobbblefoot@internet:~$ _               home  blog  projects  about  |
+----------------------------------------------------------------------+
| [##############......................] 38%    reading progress       |
|                                                                      |
| <- the log / No.003                                                  |
|                                                                      |
| POST TITLE IN DISPLAY TYPE                  +- contents ---------+   |
| Dec 14, 2026 | updated Dec 20 | 6 min       | 1. First heading   |   |
| #notes  #c                                  | 2. Second heading  |   |
|                                             | 3. Third heading   |   |
| Body text in a proportional reading face,   +--------------------+   |
| 60 to 70 characters per line, line height                            |
| 1.6. Mono is for labels and code only.                               |
|                                                                      |
| ## A heading  #         anchor link shows on hover and on focus      |
|                                                                      |
| +- main.c ---------------------------- [copy] +                      |
| | int main(void) {                            |                      |
| |     return 0;                               |                      |
| | }                                           |                      |
| +---------------------------------------------+                      |
|                                                                      |
| --------------------- e|--0--2--3--| ---------------------           |
| <- older: Post title              newer: Post title ->               |
| related: Post title | Post title                                     |
+----------------------------------------------------------------------+
| return 0;    rss   colophon   v1 archive       e|--0--3--5--3--|     |
+----------------------------------------------------------------------+
```

Prose is never framed or set in monospace. ASCII appears around the article as the progress bar, the code-block frame and the divider.

### Article, phone

```text
+----------------------------------+
| wobbblefoot@internet:~$ _        |
| home  blog  projects  about      |
+----------------------------------+
| [########............] 38%       |
| <- the log / No.003              |
|                                  |
| POST TITLE IN                    |
| DISPLAY TYPE                     |
| Dec 14, 2026 | 6 min             |
| #notes  #c                       |
|                                  |
| > contents (tap to open)         |
|                                  |
| Body text at 17 to 18px in the   |
| reading face. Full width, 16px   |
| side padding, no ASCII frame     |
| around prose.                    |
|                                  |
| +- main.c ----------- [copy] +   |
| | int main(void) {   scroll> |   |
| +----------------------------+   |
|                                  |
| <- older            newer ->     |
+----------------------------------+
| return 0;   rss   colophon       |
+----------------------------------+
```

The table of contents collapses into a native `details` element. Wide code scrolls inside its own box, and the page never scrolls sideways.


## ASCII responsiveness and accessibility

Every drawing is a fixed character grid with a declared size. Each has two hand-made compositions, at 72 and 36 columns, and a role, which is either decorative or meaningful. A wide drawing is never shrunk to fit a phone.

The numbers in this section assume Departure Mono. If ui picks another art font, it recomputes them. The pattern stays the same.

### How many characters fit

Computed from measured character widths, with 16 px of padding on each side.

| Viewport | Departure Mono 11 px | Departure Mono 13 px | Departure Mono 16.5 px | Typical mono 14 px | Typical mono 16 px |
| --- | --- | --- | --- | --- | --- |
| 320 px | 41 | 34 | 27 | 34 | 30 |
| 360 px | 46 | 39 | 31 | 39 | 34 |
| 390 px | 51 | 43 | 34 | 42 | 37 |
| 768 px | 105 | 89 | 70 | 87 | 76 |
| 1280 px | 178 | 150 | 118 | 148 | 130 |

"Typical mono" means a 0.600 em width, which JetBrains Mono, Commit Mono, IBM Plex Mono and Geist Mono all share.

Two rules follow:

- **Phone art is at most 36 columns.** At 11 px that fits every phone from 320 px up, with room to spare.
- **Desktop art is at most 72 columns.** At 16.5 px it needs about 790 px. Between 600 and 790 px, it shows at 11 px.

### The pattern: fit, floor, swap

1. **Declare the grid.** Each drawing states its columns and rows.
2. **Reserve the box.** Width is columns × `1ch`, and height is rows × the line height. The page cannot shift when fonts load.
3. **Swap, don't shrink.** A container query shows the 72-column file when it fits and the 36-column file when it does not.
4. **Hold a floor.** Decorative art never goes below 11 px. Diagrams that carry meaning never go below 12 px.
5. **Scroll only as a last resort.** A meaningful diagram may scroll inside its own box. The page itself never scrolls sideways.

Browser zoom comes for free. Zooming to 200% narrows the container, so the phone composition appears.

### Where artwork lives

| Option | Use it for | Trade-off |
| --- | --- | --- |
| Text file in `src/ascii/`, imported as raw text into a component | Everything of two or more lines. The default | One extra file per drawing; safe from formatters and from the template parser |
| Wide and narrow pair of text files | Anything wider than 36 columns | Two drawings to maintain |
| Inline in markup | One-line ornaments only | Braces and angle brackets are template syntax in `.astro` files, and Astro 7's compiler is stricter about malformed markup |
| Generated by CSS, with `content` strings or repeating backgrounds | Stretchy borders and rules that are pure decoration | Not selectable and not seen by assistive technology, which is correct for decoration |
| Frames file, one drawing per block | Animation | Size grows with frame count; see the motion section |

A reusable component, sketched to show the architecture only:

```astro
---
// src/components/AsciiArt.astro (sketch, not implementation)
import wide from '../ascii/hero.wide.txt?raw';
import narrow from '../ascii/hero.narrow.txt?raw';
const { label, decorative = false } = Astro.props;
---
<figure class='ascii' translate='no'
  role={decorative ? undefined : 'img'}
  aria-label={decorative ? undefined : label}
  aria-hidden={decorative ? 'true' : undefined}>
  <pre class='ascii__wide'>{wide}</pre>
  <pre class='ascii__narrow'>{narrow}</pre>
</figure>
```

Rendering the text through an expression escapes it, so characters like `<` and `{` inside a drawing cannot break the page.

### CSS that keeps a grid intact

```css
.ascii pre {
  font-family: var(--font-art);
  font-size: var(--art-size, 11px);
  line-height: calc(14 / 11);        /* Departure Mono's cell: 7 by 14 px at 11 px */
  white-space: pre;                  /* keep every space and line break */
  letter-spacing: 0;
  word-spacing: 0;
  font-variant-ligatures: none;      /* stop -> and == fusing into one glyph */
  font-kerning: none;
  font-synthesis: none;              /* fake bold changes character widths */
  text-size-adjust: 100%;            /* stop phones inflating the text */
  -webkit-text-size-adjust: 100%;
  margin: 0;
}
.ascii { container-type: inline-size; max-width: 100%; }
```

The line-height value comes from the font's own metrics, which give a natural 1.27. Box-drawing lines join only when it matches, so the prototype must confirm it.

The files need the same care as the CSS:

- Spaces only, never tabs.
- An `.editorconfig` rule that keeps trailing whitespace in `src/ascii/`.
- `.prettierignore` covering `src/ascii/`.
- `.gitattributes` forcing LF line endings.
- `translate='no'` on every drawing, so browser translation cannot rewrite it.
- A CI test that every line in a drawing has the same length and uses only allowed characters.

### Accessibility by case

W3C treats ASCII art as non-text content, so it needs a text alternative. See [technique H86](https://www.w3.org/WAI/WCAG22/Techniques/html/H86.html), and failure F72 when the alternative is missing.

| Case | Markup | Notes |
| --- | --- | --- |
| Decorative drawing | `aria-hidden='true'` | Skipped entirely. Must not contain links or buttons |
| Meaningful drawing | `role='img'` with `aria-label`, or a `figure` named by its `figcaption` | The label describes the picture, not the characters |
| Wordmark | A real `h1` holding the name; the drawing inside is hidden from assistive technology | Search engines and screen readers get plain text |
| Clickable drawing, such as a bug or a guitar | A real `button` with a text name; the glyphs are its visible face | Works with Enter and Space; visible focus ring; at least 24 by 24 CSS px, aiming for 44 |
| Scrollable diagram | `tabindex='0'`, `role='region'`, a label | Keyboard users can scroll it |
| Animated drawing | Same static label; never a live region | Frame changes are not announced |

Known limits:

- A visitor who forces wider letter spacing or a large minimum font size can break the alignment. That is acceptable because each drawing has a text alternative.
- Screen readers cannot pass on the fun of the art. Good labels and plain content of the same quality are the fair substitute.

### Turning images into ASCII

Any image can become real text at build time. A typical 80 by 40 result is about 3 KB.

The pipeline runs locally, and its output is committed as text:

1. Start from an image wobbblefoot owns, cropped separately for 72 and 36 columns.
2. Convert to greyscale and stretch the contrast. Remove busy backgrounds.
3. Sample one value per character cell. A cell is twice as tall as it is wide, so rows are half what the pixel ratio suggests.
4. Map brightness to characters with a ramp measured from the real font, darkest to lightest.
5. Match edges to shaped characters such as `/`, `|`, `_` and `-`. This step decides whether the output is crisp or a blur.
6. Dither to smooth gradients, if needed.
7. Write the wide and narrow text files, then retouch by hand.

| Image type | Treatment |
| --- | --- |
| Hero and decorative illustration | Full conversion, retouched by hand |
| Project thumbnails | An ASCII "poster" that swaps to the real screenshot on tap |
| Screenshots, code, charts, diagrams | Keep as a compressed image inside an ASCII frame, or redraw as a true ASCII diagram |
| Small portraits | Avoid; faces need 72 columns or more to read as faces |
| GIFs and video | Convert to a short frame sequence, 36 frames at most |

Three constraints:

- Conversion does not change who owns an image. The pipeline takes only wobbblefoot's own photos, screenshots and drawings, or public-domain sources.
- Every converted image still needs alt text, and the content schema requires it.
- The converter stays out of the deployed site. It is a local script, so it adds no build dependency and nothing for visitors to download.

## ASCII motion system

The site moves through five repeatable animation patterns. Each one is a single block of text, updated 8 to 12 times a second, and each one can be stopped. The techniques and the "What moves where" table are ideas. The budgets and the usability rules further down are fixed.

### Five techniques

| Technique | How it works | Script cost | Use it for |
| --- | --- | --- | --- |
| CSS only | Stepped keyframes on widths measured in characters; opacity blinks; native page transitions | None | Cursor, rules that draw themselves, page wipes, the reading-progress bar |
| Frame player | Pre-drawn frames in a text file; one text node swapped on a timer | About 1 KB plus the frames | Hero scene, mascot, interest icons |
| Procedural field | A small function picks a character for each cell from its position and the time | 1 to 2 KB; processor work every frame | Starfield behind the hero, the equaliser |
| Text effects | Characters scramble or type on once, then stop | Under 1 KB | Heading reveals |
| Canvas | Glyphs painted as pixels | Fastest for huge grids | Not recommended. The art stops being real text, which the brief requires |

### What moves where

| Place | Animation | Starts | Runs for | Technique |
| --- | --- | --- | --- | --- |
| Header brand | Cursor blinks after the prompt | Page load | 5 seconds, then rests until hover or focus | CSS |
| Hero wordmark | The three Bs wobble | Page load | 3 seconds, then settles; replays on hover | Frames |
| Hero terminal display | Idle loop: drifting dots, a cursor, one wandering bug | In view | Loops while motion is on | Frames at 10 per second |
| Hero background | Slow starfield in the dim colour | In view | Loops at 8 per second | Procedural |
| Mascot | Blinks; grins on hover; looks surprised when a bug is caught; dozes after a minute idle; winces at game over | Events and timers | One to three frames each | Frames |
| Section rules | Draw left to right | Scrolled into view | 400 ms, once | CSS |
| Interests | Equaliser bars, a flipping page, a crawling bug | Hover, focus or in view | 2 to 3 seconds | Frames |
| Blog archive | Leader dots march on the hovered row | Hover or focus | While hovered | CSS |
| Article | Progress bar fills | Scrolling | Follows the scroll | CSS scroll timeline, with a static fallback |
| Page change | Quick scanline wipe | Navigation | 200 ms | Native cross-document view transition |
| Arcade | Snake, a maze chase, a rock shooter | A visitor finds the cursor | Until they stop | Game modules loaded on demand |
| 404 page | The mascot shrugs; the terminal's cursor still works | Page load | Shrug once; game on request | Frames, then a game module |
| Home page, first load of a visit | A wall of water-like characters falls; the page appears above its trailing edge | Page load | 1.2 seconds at most, once per visit | CSS transform on one text layer |

Native view transitions need no script. They work in Chrome and Edge 126+ and Safari 18.2+, and other browsers navigate normally. See the [support summary](https://css-tricks.com/cross-document-view-transitions-part-1/).

### The waterfall intro

On the first home-page load of a visit, a full-screen wall of water-like characters drops from top to bottom in at most 1.2 seconds, and the page appears above its falling edge. wobbblefoot answered four questions about it, and this section turns the answers into a starting specification. The fixed parts are once per visit, 1.2 seconds at most, skippable at once, never in the way, and never delaying content. The water is the starting idea, and ui may design a different intro within those limits.

```text
 wobbblefoot@internet:~$ _     home blog
 Turning coffee into bugs since 2020.
 Currently in college, permanently in...
 ~ ~~ ~~~ ~ ~~ ~~~~ ~ ~~ ~~~ ~ ~~ ~~~ ~~
 |!:|.!:|!:'|!:|!:|.!:|!:|!:'|!:|!:|.!:|
 !:|!:'|!:|.!:|!:|!:'|!:|.!:|!:|!:'|!:|!
 |.!:|!:|!:'|!:|.!:|!:|!:|!:'|!:|.!:|!:|
```

| Decision | Specification |
| --- | --- |
| How often | Once per visit, remembered for the browser session. A `[ replay intro ]` link in the footer plays it again |
| Duration | 1.2 seconds at most. The fall speeds up like gravity, so the top of the page is visible within the first third of a second |
| Shape | A single ragged waterline that travels down the screen. Everything above it is the finished page |
| Characters | Water-like symbols only: bars, exclamation marks, colons, dots, apostrophes and tildes, in white and grey, with a yellow waterline |

How it stays fast:

- **The page is already there.** The site renders normally underneath. The water is a fixed layer on top, and nothing loads behind it.
- **One cheap animation.** The wall is one block of text that slides down with a CSS transform, which the browser runs without recalculating layout. No script runs per frame.
- **A tiny gate.** A few lines of inline script decide before first paint whether to show the wall. It shows only on the first load of the session, with motion allowed, on the home page.
- **Never in the way.** The layer ignores pointer events, so links underneath work as soon as they are visible. Any key, click, tap or scroll removes it at once.
- **Text, not pixels.** The wall is real characters in a layer hidden from assistive technology, sized to the viewport once.

The intro does not play in these cases:

- The visitor's system asks for reduced motion, or the motion switch is off.
- JavaScript is off. The page appears with no intro.
- Any page other than home, and any later return to home in the same visit.

The prototype must check that the intro does not push Largest Contentful Paint past its target. If it does, shorten the fall before changing anything else. Nothing waits on the intro, so it is not a loading screen, but it still has to justify its 1.2 seconds.

### Budgets that keep it fast

- **Frame rate.** 12 a second at most for drawn frames, and 8 to 10 for fields. One shared clock drives everything.
- **Grid size.** Looping art stays within 72 by 24 on desktop and 36 by 18 on phones.
- **One write per frame.** Each frame is a single text assignment, never thousands of coloured spans. Colour comes from at most two stacked layers.
- **Fixed boxes.** Each drawing has a set size and CSS containment, so a frame swap cannot reflow the page.
- **Automatic pausing.** Animation pauses when the tab is hidden, when the drawing is off-screen, under reduced-motion settings, and when the visitor switches motion off.
- **Short loops.** 12 to 36 frames. For scale, the Ghostty hero is reported at 235 frames of 100 by 41 characters, roughly 960 KB of raw text, while this site's whole home page budget is 250 KB.
- **A baseline without script.** The first frame is ordinary HTML text. The page is complete before any script runs, and frames load after first paint.
- **Total script.** 15 KB compressed up front for the player, fields and discoveries. Audio and each game load only on demand, at under 4 KB each.

### Rules that keep it usable

- **One switch.** A real button labelled `[motion: on]` sits in the header status line on desktop and in the footer on phones. It remembers its state, and it starts off for visitors whose system asks for reduced motion.
- **The five-second rule.** WCAG requires a way to pause anything that starts by itself and moves for more than five seconds ([SC 2.2.2](https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide)). The loops exist only because the switch does.
- **No flashing** more than three times a second.
- **Reduced motion** means static first frames, instant reveals and no page-transition animation.
- **Nothing essential moves.** No content waits behind an animation, and there are no loading screens.

### The arcade: three games in the terminal display

The hero's framed terminal idles with animation. When a visitor clicks or tabs to its blinking cursor, it becomes a tiny arcade. The page has no play button, menu or hint, and nothing loads until someone finds it.

The three games and the rules below are wobbblefoot's decision. The terminal as the way in, the themes in the table and the grid sizes are starting ideas.

| Game | Idea | Controls | What makes it this site's own |
| --- | --- | --- | --- |
| Snake | Grow by eating; do not hit the snake's own body or the wall | Arrow keys or WASD; swipe or the touch pad | The snake is a call stack. Each pickup pushes a frame; a crash is a stack overflow |
| Maze chase | Clear every dot in a maze while chasers hunt the player | Same | The player is a cursor, the chasers are bugs, and a coffee pickup lets the player squash them |
| Rock shooter | Turn, thrust and shoot drifting rocks that split | Left and right to turn, up to thrust, Space to fire; touch buttons | The rocks are memory leaks. Clear the heap |

On naming: Pac-Man and Asteroids are other companies' games. Their rules can be reused freely, but their names, characters and maze cannot. The plan therefore specifies original games in those genres, with their own maze, art and titles. This is caution, not legal advice.

Rules that keep the games from hurting usability:

- **Opt-in only.** The way in is the terminal's cursor, a real button styled as part of the display, with a clear focus ring for keyboard users. A classic cheat-code key sequence opens it too. Nothing starts by itself.
- **No keyboard trap.** Keys are captured only while a game has focus. Esc always quits and returns focus to the terminal's cursor. Otherwise arrow keys scroll the page as normal.
- **Touch.** A pad of buttons at least 44 px square appears under the display, and swipes work for Snake and the maze. Page scrolling is locked only inside the display during play.
- **Pausing.** A game pauses when the tab is hidden, the display scrolls away, or the window loses focus.
- **Screen readers.** The display is a labelled region described as an optional game. Only the final score is announced.
- **Reduced motion.** The idle loop is off, but a game the visitor chose to start still runs.

Cost and safety:

- Each game is its own module, under 4 KB compressed and fetched on first play. Visitors who never play download nothing.
- Games draw into the same single text block as the animations, at 8 to 10 steps a second for Snake and the maze, and 15 for the shooter.
- High scores stay in the browser. There is no leaderboard and no network call, so there is nothing to cheat, spam or attack.
- Grids are 44 by 18 on desktop and 28 by 16 on phones, so the maze is designed once at the phone size.

Build order: Snake first, because it is the smallest and works best on touch. Ship it, then add the maze chase, then the shooter. Each game stands alone.

### Discoveries

Discoveries are for people who go looking. Nothing in this list is announced, labelled or explained on the page. Each still has a real control that the keyboard can reach, so finding one takes curiosity, not a mouse.

- **The arcade.** Reached through the terminal's blinking cursor, as described above.
- **A hidden command line.** For visitors who find out that the terminal accepts typed commands. Codes open the games, sound, the bonus page and other eggs.
  - Navigation never depends on it: every page is a plain link.
  - It is a real text input with an accessible name.
  - Whatever a visitor types is matched against a fixed list. It is never run as code, never written into the page as HTML and never sent anywhere.
  - Its script loads with the arcade, on demand.
- **The delayed visitor line.** After a minute or so, or when the visitor comes back to the tab, the status line says one short thing it shouldn't know, such as "it's 03:12 in chicago. you should be asleep."
  - It uses at most two facts: local time and time-zone city, battery level, processor cores or device type.
  - Everything is read in the browser and sent nowhere. Fingerprinting signals such as the graphics card's name are never read.
  - The colophon says so in one plain line, next to a "forget me" button that clears everything the site stored.
  - wobbblefoot approves the message templates.
- **A mystery trail.** Clues hide in source comments, page titles, drawings and status lines. Each gives a code for the command line, and following them all leads to the bonus page.
  - Every egg still works on its own.
  - At least one route through the trail works by keyboard and screen reader alone, and no clue needs a mouse.
  - wobbblefoot writes or approves every clue.
- **The bug hunt.** Seven small ASCII bugs sit in corners of the site in the dim colour. Each is a real button, so keyboard users can find them too. A counter appears in the status line only after the first catch. A caught bug flashes red. Catching all seven reveals a link to a bonus page.
- **The mascot.** One small original character with no name. It lives in the status line and turns up in empty states and error messages, changing expression as things happen. Left idle, it sometimes glances toward a nearby secret. Its final art is a design task for wobbblefoot to approve, and nobody has drawn it yet. The face in the wireframes is a stand-in.
- **Rotating status lines.** Messages such as "coffee: CRITICALLY LOW" rotate from a list wobbblefoot controls. They are jokes, never claims about wobbblefoot.
- **A note in the source.** A greeting in an HTML comment for people who view source, in the spirit of V1's 4 a.m. comment.
- **The V1 museum.** A footer link to the old site.
- **Hidden page.** Unlisted, left out of the sitemap, and holding nothing private. It is a reward, not a secret.

Progress is stored in the browser only. Nothing essential ever depends on a discovery.

### When something goes wrong

The mascot appears on every error the site itself can show. GitHub's own error pages are outside the site's control.

| Situation | What the visitor sees | Can the site design it? |
| --- | --- | --- |
| Unknown address (404) | The mascot shrugging, a plain "page not found" line, links home and to the blog. The terminal sits there with its usual quiet cursor | Yes |
| A game, sound or animation file fails to load | The mascot wincing inside the terminal display, one line of explanation and a retry button. The rest of the page is unaffected | Yes |
| A script error | The affected piece falls back to its static first frame with a small mascot note. Never a blank page | Yes |
| JavaScript switched off | No error, because the site works. The terminal shows the mascot and a note that games need JavaScript | Yes |
| Offline while browsing | The browser's own offline page | Not at launch. A small service worker could add a mascot page later |
| GitHub's server faults and rate limits | GitHub's standard pages | No. Only a custom domain behind a CDN would allow it |

Error copy rules: say what happened and what to do next in plain words first, and joke second. Never blame the visitor, and never invent error codes.

### Musical easter eggs

All sound is synthesised in the browser with the Web Audio API. There are no audio files, so sound costs zero bytes and raises no music-licensing question.

| Egg | How it is found | What happens |
| --- | --- | --- |
| Sound | A dim, unlabelled note glyph in the footer | Clicking it switches sound on. Nothing plays before that, and browsers block audio before a click anyway |
| Playable tab dividers | They look like ordinary dividers. Once sound is on, they glow faintly on hover | Clicking one plays it as plucked notes. Tablature is already ASCII, so the divider is the score |
| Equaliser | Hover the Music interest | Bars pulse, and they follow the real signal while a tab is playing |
| Keyboard synth | On the bonus page | The home row plays a scale and an ASCII keyboard lights up |
| Band mode | A classic cheat-code key sequence | The footer rule becomes an equaliser for five seconds |
| Game sounds | Play a game with sound switched on | Blips, a pickup arpeggio and a game-over phrase |
| "Now spinning" | A line on the colophon page | Plain text from a data file that wobbblefoot edits by hand |

The tabs use original riffs or public-domain melodies. Tablature of commercial songs is covered by the same rights as their sheet music.

## Technology comparison

Astro 7 fits best. It scores 8.5 of 10 on wobbblefoot's four equal priorities and 8.9 on the brief's original weights. Hugo comes second on the equal weights because its design makes it the most secure, but it makes the interactive ASCII work harder.

### Where each option stands today

| Option | Latest stable found | Runtime | Status notes |
| --- | --- | --- | --- |
| [Astro](https://docs.astro.build/en/upgrade-astro/) | 7.4.13, 18 Nov 2026 | Node, Vite 8 | [7.0](https://astro.build/blog/astro-7/) shipped 22 Jun 2026 with a Rust compiler, a new default Markdown processor and stricter HTML checking. The CSP and Fonts APIs became stable in [6.0](https://astro.build/blog/astro-6), 10 Mar 2026. MIT licence |
| [Eleventy](<https://en.wikipedia.org/wiki/Eleventy_(software)>) | 3.1.8, 3 Nov 2026 | Node | Being [renamed Build Awesome](https://www.adamdjbrett.com/blog/2026-11-16-getting-started-11ty-build-awesome/); version 4 is still alpha under a new package name |
| [Hugo](https://releasebot.io/updates/hugo) | 0.168.0, 14 Oct 2026 | One Go binary | Very frequent releases; no package manager needed |
| [Jekyll](https://pages.github.com/versions) | 4.4.x upstream; GitHub's built-in build pins 3.10.0 | Ruby | Using a current Jekyll on Pages needs an Actions build anyway |
| Plain HTML, CSS, JS | Not applicable | None | What V1 is |

On ownership, a [third-party article](https://rocket-monkeys.com/en/blog/why-astro/) reports that the company behind Astro joined Cloudflare in January 2026. That is not confirmed from a primary source. The framework remains open source.

### Criterion by criterion

| Criterion | Astro | Eleventy | Hugo | Jekyll | Plain |
| --- | --- | --- | --- | --- | --- |
| Development speed | Components and hot reload; best documentation support for AI tools | Quick once conventions exist; more glue code | Instant rebuilds; templates slow custom UI work | Fine for stock blogs; slow for custom design | Fast for one page, slow for many |
| Learning curve | Moderate; files look like HTML | Low to moderate | Steep template language | Low, plus Ruby setup | None |
| Build performance | Seconds at this size | Seconds | Fastest by far | Slowest | None |
| Runtime performance | No JavaScript unless the site adds it | Same | Same | Same | Whatever the site ships |
| Components | First-class, with scoped styles | Includes, shortcodes | Partials, shortcodes | Includes | Copy and paste |
| Markdown and content | Collections with typed, validated front matter | Markdown plus data files; no validation by default | Front matter and tags built in | Posts and collections | Manual |
| Blog features | Official RSS and sitemap packages; tags by routes | Plugins | RSS, tags, drafts built in | Plugins | Manual |
| Search | Pagefind indexes any built site | Same | Same | Same | Same |
| SEO | Canonical URLs from one `site` setting | Manual templates | Built-in helpers | Plugin | Manual |
| Accessibility | Dev toolbar includes audits | Nothing built in | Nothing built in | Nothing built in | Nothing built in |
| Dependencies | Largest: `astro` alone lists 52 direct packages | Smaller npm tree | Zero | Ruby gems | Zero |
| GitHub Pages | Official action | Generic Node workflow | Starter workflow | Native | Native |
| Maintenance | Two major versions in four months of 2026 | Rename and v4 transition pending | Small breaking changes often; a pinned binary works forever | Slow and stable, but ageing | Nothing to upgrade, everything to edit by hand |

At this site's size, build speed does not matter, because every option builds in seconds. Visitor speed depends on what the site ships, not on the generator.

### Scores on the four equal priorities

Each priority is 25%. Scores are 0 to 10.

| Priority | Astro | Eleventy | Hugo | Jekyll | Plain |
| --- | --- | --- | --- | --- | --- |
| Speed for visitors | 9 | 8 | 9 | 7 | 8 |
| Security | 7 | 7 | 9 | 7 | 9 |
| Fun: how much it helps build the playful parts | 9 | 7 | 6 | 5 | 6 |
| Usability for visitors and for wobbblefoot as author | 9 | 8 | 8 | 7 | 3 |
| **Total** | **8.5** | **7.5** | **8.0** | **6.5** | **6.5** |

The reasons, row by row:

- **Speed.** All five can ship identical static pages. Astro and Hugo score highest for built-in help: asset fingerprinting, font fallback metrics, image processing and prefetch. Plain HTML has the highest ceiling and no safety net.
- **Security.** The output is equally safe everywhere, and the difference is the build chain. Hugo and plain HTML pull in no packages. Astro and Eleventy depend on npm, which had repeated worm outbreaks in 2025 and 2026. Astro earns a point back for generating content-security-policy hashes.
- **Fun.** Components, scoped styles, raw text imports and small typed scripts make the ASCII and animation work easy in Astro. Hugo's templates make interactive pieces awkward. Plain HTML means repeating every header by hand.
- **Usability.** Astro's validated front matter turns a mistyped date into a clear build error. Plain HTML fails the publishing requirement outright, since every post would be a hand-made page.

If security were the only criterion, Hugo or plain HTML would win. The security section shows how to close most of that gap.

### Cross-check on the brief's original weights

| Area | Weight | Astro | Eleventy | Hugo | Jekyll | Plain |
| --- | --- | --- | --- | --- | --- | --- |
| Visual identity and originality | 20% | 9 | 8 | 7 | 6 | 9 |
| Fun, personality, exploration | 20% | 9 | 7 | 6 | 5 | 6 |
| UI/UX and usability | 15% | 9 | 8 | 8 | 7 | 7 |
| Development speed | 15% | 9 | 7 | 6 | 6 | 4 |
| Runtime performance | 10% | 9 | 9 | 9 | 8 | 9 |
| Blog architecture | 10% | 9 | 8 | 9 | 8 | 2 |
| GitHub Pages compatibility | 5% | 9 | 8 | 9 | 10 | 10 |
| Maintainability | 5% | 7 | 7 | 9 | 6 | 5 |
| **Weighted total** |  | **8.9** | **7.7** | **7.4** | **6.6** | **6.5** |

The first two rows need a caution. No framework creates visual identity or fun. Those scores measure friction, meaning how much each tool slows this particular design, and they are judgement calls.

### Styling approach

| Approach | Speed of work | Creative control | Maintainability | Responsive work | Dependency weight | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| Global CSS with custom properties | 7 | 10 | 8 | 9 | 10 | Use for tokens and base styles |
| Astro scoped styles per component | 8 | 10 | 9 | 9 | 10 | Use for everything component-specific |
| CSS Modules | 7 | 9 | 8 | 9 | 10 | Redundant next to scoped styles |
| Tailwind CSS | 9 | 6 | 7 | 9 | 6 | Not for this site |
| Sass | 6 | 9 | 7 | 9 | 8 | Unneeded; native nesting and variables cover it |

Tailwind is ruled out for four reasons:

- This design's units are characters and line heights, with column counts per drawing. Those are all custom values, where utility classes help least.
- Long class lists make ASCII-heavy templates harder to read.
- It adds a build dependency with no benefit to visitors.
- It is at its best on conventional interfaces, and V2 avoids the conventional look.

The site uses modern CSS instead: custom properties, nesting, cascade layers, container queries, and the `ch` and `lh` units.

### Blog tooling

| Tool | Verdict | Reason |
| --- | --- | --- |
| Content Collections | Needed | Typed front matter; a bad date or missing description fails the build |
| Zod | Built in | Imported from `astro/zod`; do not install it separately |
| Shiki | Built in | Highlights at build time with no visitor script. Its inline styles interact with the security policy; see the security section |
| `@astrojs/rss` | Needed | A feed in about fifteen lines |
| `@astrojs/sitemap` | Needed | Generated from the `site` setting |
| Pagefind | Later | No posts exist yet. Tags cover discovery until roughly 25 posts |
| MDX | Later | Only if a post needs an embedded component |
| Reading-time plugin | Not needed | Count words in the entry's raw body, in about five lines |
| React, Next.js, a CMS, a database, authentication, any backend | Not needed | Each adds more to attack and more to maintain. None serves a static personal site |

### Hosting

The site stays on GitHub Pages, because the case for moving is weak.

- **For staying.** It is free, HTTPS is automatic on `github.io`, and wobbblefoot already uses it. The published [limits](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits) are generous: 1 GB per site and a soft 100 GB of bandwidth a month.
- **Against.** No custom response headers, fixed cache lifetimes, and the repository must be public on the free plan.
- **When to revisit.** If wobbblefoot buys a custom domain, a free CDN in front could add real security headers and long cache lifetimes.

## Technical architecture

The site is one Astro project with about sixteen components, two content collections, four stylesheets, a few small scripts, and all artwork as text files. It has no UI framework and no runtime dependencies.

### Pages

| Route | Purpose | Notes |
| --- | --- | --- |
| `/` | Home: hero with the terminal arcade, about, interests, latest posts, projects, contact | About and contact are sections, not thin separate pages |
| `/blog/` | Archive, newest first, grouped by year | Shows the empty state until a post exists |
| `/blog/<slug>/` | One article | Generated from a Markdown file |
| `/blog/tags/<tag>/` | Posts with one tag | Only tags in use are generated |
| `/projects/` | Project index | Fully built now; empty state until wobbblefoot adds entries |
| `/projects/<slug>/` | Project detail | Generated only for entries that have body text |
| `/colophon/` | How the site is made; font and licence credits; link to V1 | Also where the bug-hunt rules live |
| `/rss.xml`, `/sitemap-index.xml`, `/404.html` | Feed, sitemap, and the error page with the mascot |  |
| `/secret/` | Bonus page | Unlisted, `noindex`, left out of the sitemap |
| `/links/` | wobbblefoot's own 88x31 button, friends' buttons, a webring and the guestbook | Linked from the footer, not the main nav. Buttons are copied to the site, never hotlinked. Ring links are plain links, with no ring scripts. The guestbook is a GitHub Discussion, and wobbblefoot copies approved entries onto the page by hand |

Navigation is the brand plus four links: home, blog, projects, about. The projects link and homepage section appear when the first project file exists, so visitors never land on an empty menu item.

### Directory structure

```text
wobbblefoot.github.io/
├── .github/
│   ├── workflows/deploy.yml      build and deploy on push to main
│   ├── workflows/ci.yml          checks on pull requests
│   └── dependabot.yml            weekly updates with a cooldown
├── .claude/
│   ├── settings.json             shared permission rules
│   ├── rules/ascii.md            loads only when art files are touched
│   └── skills/
│       ├── ascii-design-system/  SKILL.md, glyphs.md, tokens.md
│       ├── blog-authoring/       SKILL.md, template.md
│       └── site-quality-audit/   SKILL.md, checklist.md
├── public/
│   ├── favicon.svg  robots.txt
│   └── licenses/                 OFL texts for the fonts
├── src/
│   ├── ascii/                    every drawing, as .txt
│   │   ├── hero.wide.txt  hero.narrow.txt  attract.frames.txt
│   │   └── mascot/  bugs/  dividers/  wordmark/
│   ├── assets/fonts/             vendored WOFF2 files
│   ├── components/
│   │   ├── AsciiArt.astro        static drawing, wide and narrow
│   │   ├── AsciiAnim.astro       frame player wrapper
│   │   ├── Arcade.astro          terminal display, idle loop, game launcher
│   │   ├── Mascot.astro          one character, several expressions
│   │   ├── FrameRule.astro       the '#2 blog ()' heading rule
│   │   ├── SiteHeader.astro  SiteFooter.astro  StatusLine.astro
│   │   ├── PostList.astro  PostMeta.astro  TagList.astro  Toc.astro
│   │   ├── ProjectCard.astro  EmptyState.astro  ErrorNotice.astro
│   │   └── SeoHead.astro
│   ├── content/
│   │   ├── blog/                 2026-12-01-example.md
│   │   └── projects/             one .md per project
│   ├── content.config.ts         both collections and their schemas
│   ├── data/site.ts              taglines, nav, links, status messages
│   ├── data/links.ts             88x31 buttons, webring, guestbook entries
│   ├── layouts/                  BaseLayout.astro  PostLayout.astro
│   ├── pages/                    routes listed above
│   ├── scripts/                  motion.ts  eggs.ts  audio.ts
│   │   └── games/                snake.ts  maze.ts  rocks.ts (on demand)
│   └── styles/                   tokens.css  base.css  prose.css  ascii.css
├── tools/img2ascii.mjs           local converter; output is committed text
├── tests/                        smoke, overflow, a11y, csp, ascii-lint
├── astro.config.mjs  tsconfig.json  package.json  pnpm-lock.yaml
├── pnpm-workspace.yaml           supply-chain settings
├── .editorconfig  .gitattributes  .prettierignore  .nvmrc
└── CLAUDE.md  README.md  LICENSE  LICENSE-content
```

The rule for growth: no new component or abstraction until the same markup has been written three times. The `.claude/` folder also holds the team files from AGENT_TEAM.md.

### Content model

This is a shape to check against current documentation during setup, not final code.

```ts
// src/content.config.ts (shape)
import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const blog = defineCollection({
  loader: glob({ base: './src/content/blog', pattern: '**/*.md' }),
  schema: z.object({
    title: z.string().max(80),
    description: z.string().min(20).max(160),
    pubDate: z.coerce.date(),
    updatedDate: z.coerce.date().optional(),
    tags: z.array(z.string().regex(/^[a-z0-9-]+$/)).max(5).default([]),
    draft: z.boolean().default(false),
    cover: z.string().optional(),      // name of a drawing in src/ascii/
    coverAlt: z.string().optional(),   // required whenever cover is set
  }),
});

const projects = defineCollection({
  loader: glob({ base: './src/content/projects', pattern: '**/*.md' }),
  schema: z.object({
    title: z.string(),
    summary: z.string().max(200),
    status: z.enum(['active', 'finished', 'paused', 'archived']),
    started: z.coerce.date(),
    repo: z.url().optional(),
    live: z.url().optional(),
    stack: z.array(z.string()).default([]),
    featured: z.boolean().default(false),
    draft: z.boolean().default(false),
  }),
});

export const collections = { blog, projects };
```

Decisions inside the model:

- **Tags only, no categories.** One taxonomy is enough for a one-person blog, and a second one goes unmaintained.
- **File names** are `YYYY-MM-DD-slug.md`. The loader strips the date, so the address is `/blog/slug/`.
- **Issue numbers** are computed from date order, not typed by hand.
- **Reading time** is computed from the word count of the raw body.
- **The table of contents** comes from the headings Astro returns when it renders an entry. It shows when a post has three or more sections.
- **Related posts** share a tag. The page shows two at most, and nothing when there is no match.
- **Drafts** render in development and are left out of production builds.

The repository is public, so a pushed draft is readable on GitHub even though the site hides it. Unfinished posts that must stay private belong on a branch that is never pushed.

### Layouts and components

- **BaseLayout** holds the document shell: metadata, fonts, the skip link, header, `main`, footer and the two toggles.
- **PostLayout** wraps BaseLayout and adds article metadata, the table of contents, the progress bar and post navigation.
- **SeoHead** writes the title, description, canonical address, Open Graph tags and feed link from one set of props.
- **FrameRule** renders a real `h2` styled as a stack-frame rule, so structure and style stay separate.
- **EmptyState** is one component that the blog, projects and tag pages share.
- **ErrorNotice** pairs the mascot with a plain message wherever something fails.
- **Arcade** holds the terminal display, its idle loop and the game launcher.

### Styling

- `tokens.css`: colours for the dark theme, the type scale, and spacing in character cells.
- `base.css`: reset, body, links, focus rings.
- `prose.css`: article typography only.
- `ascii.css`: the grid rules from the ASCII section.
- Everything else is scoped inside its component.
- Target: under 15 KB of CSS in total. Astro inlines small stylesheets automatically.

### Scripts

Three small modules load with the page, with no libraries:

- `motion.ts` holds the clock, the frame player, the observers and the motion switch.
- `eggs.ts` holds the bug hunt, the mascot reactions, the key sequences, the delayed visitor line and the trail's progress.
- A stub waits for a click.

`audio.ts` and the three game modules are fetched only when a visitor switches sound on or starts a game. The command line's parser ships inside the arcade shell, so it loads only when the arcade opens. The site works fully without any of them.

### Feeds, sitemap and search

- **RSS** at `/rss.xml` with titles, descriptions and links. Full-text items can come later.
- **The sitemap** comes from the official integration, filtered to leave out the bonus page.
- **Search** is deferred. Tag pages are static and need no script.

### Deployment flow

```text
master -- git push --> GitHub repository (main, protected)
                            |
                            v
            Actions: build job (read-only permissions)
            checkout -> install from lockfile -> type check
            -> build -> tests -> upload Pages artifact
                            |
                            v
            Actions: deploy job (pages: write, id-token: write)
                            |
                            v
            https://wobbblefoot.github.io/   static files, HTTPS
```

## GitHub Pages deployment

The site publishes from a new public repository named `wobbblefoot.github.io`. It then lives at the domain root and needs no base path, which removes the most common way Pages sites break.

### Three ways to host it

|  | Project site, today | User site, recommended | Custom domain, optional and later |
| --- | --- | --- | --- |
| Address | `wobbblefoot.github.io/personal-website-v1/` | `wobbblefoot.github.io/` | A bought domain |
| Base path | `/personal-website-v1` on every internal link and asset | None | None |
| Main risk | Any hard-coded `/path` breaks | Lowest | DNS setup and yearly renewal |
| Cost | $0 | $0 | A yearly domain fee |

No site exists at the root address today. A check on 30 November 2026 returned an error page.

### Setup, in order

BUILD_PLAN.md Phases 1 and 2 carry out these steps.

1. Create a public repository named `wobbblefoot.github.io`, all lowercase. GitHub's instructions say an account name with capitals [must be lowercased](https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site) in this name.
2. In Settings, Pages, set Source to **GitHub Actions**.
3. Configure Astro with `site` and no `base`.
4. Add the workflow from [Astro's deployment guide](https://docs.astro.build/en/guides/deploy/github).
5. Push to `main` and run the live checklist below.

```js
// astro.config.mjs (sketch)
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

export default defineConfig({
  site: 'https://wobbblefoot.github.io',
  trailingSlash: 'always',
  build: { format: 'directory' },
  integrations: [sitemap({ filter: (page) => !page.includes('/secret/') })],
  // security.csp: see the security section
});
```

The guide's current workflow uses `actions/checkout@v7`, `withastro/action@v6` and `actions/deploy-pages@v5`. The Astro action defaults to Node 24 and detects the package manager from the lockfile. It asks for three permissions: `contents: read`, `pages: write` and `id-token: write`. Each action gets pinned to a full commit SHA when the file is written.

### How each requirement is met

| Requirement | On a user site |
| --- | --- |
| Static generation and output | `astro build` writes `dist/`; the action uploads it as the Pages artifact |
| Asset paths | Astro fingerprints files under `/_astro/`. Root-relative paths are correct at the domain root |
| Internal navigation | Links written as `/blog/` with a trailing slash; nav items defined once in `site.ts` |
| Article routes | Each post is a real file at `/blog/<slug>/index.html`, so direct visits and refreshes work |
| Fonts and images | Imported through Astro so their addresses are fingerprinted |
| RSS addresses | Built from the `site` value inside the feed endpoint |
| Sitemap addresses | Built from `site` by the integration |
| Canonical addresses | `new URL(Astro.url.pathname, Astro.site)` in one component |
| 404 behaviour | `src/pages/404.astro` becomes `/404.html`, which Pages serves for unknown paths. Its asset links must be root-absolute |
| Trailing slashes | Always link with the slash. Pages redirects the form without it, which costs a round trip |

### Failures to avoid

These are the usual ways project sites break. Most disappear at the root, but 5 to 8 still apply.

1. Root-relative links such as `/blog/` or `/styles.css` when the site lives in a subfolder.
2. Images and links inside Markdown written with a leading slash.
3. `site` set but `base` forgotten, so canonical and sitemap addresses lose the folder.
4. Feed items and Open Graph images built without the base.
5. A 404 page whose assets use relative paths. The 404 page renders at any depth.
6. File-name case. Pages is case-sensitive, and macOS and Windows are not.
7. Pages Source left on "Deploy from a branch", which runs Jekyll and skips folders whose names start with an underscore.
8. Scripts that build addresses by joining strings instead of using the URL API.

A move back to a project site would need `base` set, every internal link prefixed with `import.meta.env.BASE_URL`, and the whole checklist run again.

### The old address

GitHub Pages has no server-side redirects. The options:

| Option | What it takes | When to choose it |
| --- | --- | --- |
| Redirect | Replace V1's `index.html` with a `meta` refresh and a canonical link to the new root | Old links should land on V2 |
| Museum | Leave V1 online and link to it from the colophon | wobbblefoot wants to keep the history. First remove the unofficial streaming link, and weigh the image-rights question |
| Retire | Unpublish Pages on the V1 repository and archive it | A clean break |

The recommendation is the redirect for now. The museum works once V1 is cleaned up.

Both sites share one origin, `wobbblefoot.github.io`. The new site must not have a folder called `personal-website-v1` while the old one is published.

### Platform limits

- Published sites may be up to 1 GB, bandwidth has a soft limit of 100 GB a month, and a deployment times out after 10 minutes. See [GitHub's limits page](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits).
- On the free plan the source repository must be public.
- Sites on `github.io` are served over HTTPS automatically, per the [GitHub docs](https://docs.github.com/en/pages/getting-started-with-github-pages/securing-your-github-pages-site-with-https).
- Response headers cannot be set. Cache lifetimes are short and fixed, and community reports put them at ten minutes. Check with `curl -I` after the first deploy.

### Live checklist after the first deploy

- [ ] Home page loads over HTTPS with no console errors.
- [ ] A deep article address loads directly and after a refresh.
- [ ] A made-up address shows the custom 404 page with styles intact.
- [ ] `/rss.xml` validates and its links are absolute.
- [ ] `/sitemap-index.xml` lists only canonical addresses and leaves out the bonus page.
- [ ] View source shows the canonical tag and the security policy `meta` tag.
- [ ] The network panel shows zero third-party requests.
- [ ] The old address behaves as wobbblefoot chose.

## Security plan

The site has almost nothing to attack: no server code, database, login, forms or third-party scripts. The real risks are wobbblefoot's GitHub account, the packages that build the site, and the site's own scripts.

### Only wobbblefoot posts, and everyone reads

A static site on GitHub already works this way, with no extra system to build.

- **Publishing** means pushing a Markdown file to `main`. Only accounts with write access to the repository can do that, and wobbblefoot's is the only one.
- **Reading** means downloading finished files. Visitors never touch anything that accepts input.
- **No comments or leaderboard on the site.** The guestbook lives in a GitHub Discussion. wobbblefoot copies approved entries onto the links page by hand, so nothing a visitor writes reaches the site unreviewed.
- **A login page would make this worse.** It would be one more thing to defend.

### Threats and controls

| Threat | How likely | Control |
| --- | --- | --- |
| wobbblefoot's GitHub account is taken over | The most serious realistic risk | A passkey or hardware-key second factor; no long-lived personal access tokens; review authorised apps yearly |
| A poisoned npm package runs during install or build | Real: large npm compromises were reported in September 2025 and again in March, May and August 2026 | pnpm 12 defaults, below; a frozen lockfile in CI; about nine direct dependencies; a build job with no secrets and read-only access |
| A GitHub Action is hijacked by moving its tag | Happened to a popular action in March 2025 | Pin every action to a full commit SHA, as [GitHub recommends](https://docs.github.com/en/actions/reference/security/secure-use); use only GitHub's and Astro's actions |
| Cross-site scripting through the site's own scripts | Low | A content security policy with hashed scripts; never write URL, query or stored values, or anything typed into the command line, into the page as HTML |
| A malicious pull request | Low | Deploy only on pushes to `main`; never use the `pull_request_target` trigger; forks receive no secrets |
| Tracking or tampering by third parties | Removed | Self-host fonts and scripts; zero external origins; no analytics at launch |
| Something private committed by accident | A matter of habit | Turn on secret scanning and push protection; remember that pushed drafts are public |
| Framing the site inside another page | Of little use to an attacker | Cannot be blocked from a `meta` tag; accepted, since nothing on the site performs a sensitive action |
| wobbblefoot's other Pages projects | Low | They share this site's origin and could read its browser storage. Store only toggles, the bug count, trail progress and high scores |

### Supply-chain settings

Package managers changed their defaults during 2026 because of those outbreaks.

| Protection | pnpm 11 and 12 | npm 12 |
| --- | --- | --- |
| Dependency install scripts | Blocked unless allowed, since pnpm 10 | Off by default since 12, July 2026 |
| Wait before installing a brand-new release | 24 hours by default | Available as `min-release-age`, off by default |
| Unusual dependency sources | Blocked by default | No equivalent default found |

Sources: [pnpm 11 release notes](https://pnpm.io/blog/releases/11.0), [pnpm's supply-chain guide](https://pnpm.io/supply-chain-security), and [Socket's comparison](https://socket.dev/glossary/pnpm).

The research first recommended pnpm 11. On 30 November 2026 the plan moved to pnpm 12.23 or later. pnpm 12 keeps the same setting names and supply-chain defaults, and no default got weaker. It also reports a misspelled setting, where pnpm 11 ignored it and could silently drop the release-age cooldown. Version 12.23 applies `blockExoticSubdeps` to entries already in the lockfile. The plan also turns on `trustPolicy: no-downgrade`, which is off by default. Sources: [pnpm 12.0](https://pnpm.io/blog/releases/12.0) and [pnpm 12.23.0](https://pnpm.io/blog/releases/12.23.0). npm's `latest` tag still points at pnpm 11, and Phase 2 checks that Astro's deploy action works with a pnpm 12 lockfile. npm 12 with a release-age setting stays the simpler fallback.

### What GitHub Pages allows

| Protection | Possible? | Plan |
| --- | --- | --- |
| Content-Security-Policy | Only as a `meta` tag | Generated by Astro's `security.csp`. In a `meta` tag, `frame-ancestors`, `report-uri` and `sandbox` are ignored |
| HTTPS and transport security | Automatic on `github.io`; not configurable | Nothing to do |
| Referrer-Policy | As a `meta` tag | `strict-origin-when-cross-origin` in the base layout |
| X-Content-Type-Options, Permissions-Policy, X-Frame-Options | No | Accept; revisit with a custom domain behind a CDN |
| Cache lifetimes | No | Accept |

### The target policy

```text
default-src 'self';
script-src 'self' (hashes added by Astro);
style-src-elem 'self' (hashes added by Astro);
style-src-attr 'unsafe-inline';     only if code highlighting needs it
img-src 'self' data:;
font-src 'self';
connect-src 'self';
media-src 'self';
object-src 'none';
base-uri 'self';
form-action 'none';
```

[Astro's configuration reference](https://docs.astro.build/en/reference/configuration-reference/) sets three constraints:

- The policy is not applied in development. Test it with a production build and preview.
- It does not work together with Astro's `ClientRouter`. The site uses native cross-document view transitions, which need no script.
- The reference says Shiki's inline styles are not supported. [Astro 7.1](https://astro.build/blog/astro-710/) added attribute-level style directives that may solve this.

That last point is why the policy and code highlighting need a prototype in the setup phase. The fallback is class-based highlighting.

### Pipeline checklist

- [ ] Workflow permissions default to `contents: read`. Only the deploy job adds `pages: write` and `id-token: write`.
- [ ] Every `uses:` line is pinned to a commit SHA with the version in a comment.
- [ ] Install uses the frozen lockfile.
- [ ] Dependabot covers both npm and GitHub Actions, with a cooldown.
- [ ] The `github-pages` environment accepts deployments only from `main`.
- [ ] A ruleset on `main` blocks force pushes and deletion.
- [ ] Dependabot alerts, secret scanning and push protection are on.
- [ ] No secrets are stored, because none are needed.

### The fun features, checked

- **Games.** Static code, scores kept in the browser, no network calls. Text typed by a visitor is never rendered.
- **Sound.** Synthesised, so it needs no permission and no files.
- **Command line.** Input is matched against a fixed list of commands. It is never evaluated, never inserted as HTML and never sent.
- **Visitor line.** Reads the clock, time zone, battery level, core count and device type in the browser. Nothing leaves the device, and only a "shown" flag is stored.
- **Browser storage.** A handful of small values: toggles, high scores, the bug count and trail progress. Every read and write is wrapped, so a blocked store cannot break the page. "Forget me" in the colophon clears them all.
- **Bonus page.** Hidden, not protected. It must never hold anything private.
- **AI tooling.** MCP servers and plugins are third-party code with access to the Claude Code session. Add only the ones named in this plan, from their official sources.

### Privacy and licences

- With no cookies and no analytics, the site needs no consent banner. Visitor counts, if wanted later, need a cookieless service with its one origin added to the policy.
- The delayed visitor line reads a few device details in the browser and sends none of them. The colophon says so in one plain line and offers a "forget me" button. If the site ever sends anything anywhere, this needs a fresh look. This is not legal advice.
- The repository is currently GPL-3.0. For V2, a permissive licence for code and a separate statement for writing and artwork are worth considering. wobbblefoot decides, and this is not legal advice.
- The fonts' OFL licence texts must ship with the font files.

## Claude Code tools, skills and MCP servers

Three things are worth installing: the Astro Docs server, frontend-design and Playwright. frontend-design is already installed as a global skill, and Phase 0 copies it into ui's worktree, so the plugin is not needed. Everything else is optional or unnecessary. None of these has been installed or run yet.

### Recommendations

| Tool | Class | What it gives this project | Setup to verify before running | Cost | Cautions and overlap |
| --- | --- | --- | --- | --- | --- |
| [Astro Docs MCP server](https://docs.astro.build/en/guides/build-with-ai/) | Essential | Searches the current Astro documentation. Astro 7 changed enough that model memory is unreliable | `claude mcp add --transport http astro-docs https://mcp.docs.astro.build/mcp` | Free, no key | Official. A remote service, so queries leave the machine. Makes Context7 redundant here |
| [frontend-design](https://code.claude.com/docs/en/plugins/anthropic-marketplaces.md) | Highly recommended | Anthropic's skill for choosing a deliberate visual direction instead of a default look | Already installed as a global skill. Phase 0 copies it into ui's worktree, so the plugin install is not needed | Free with Claude Code | Claude decides when to use it. The project's own design-system skill must win any conflict |
| [Playwright](https://playwright.dev/agent-cli/introduction), as CLI or [MCP server](https://github.com/microsoft/playwright-mcp) | Highly recommended | Lets Claude open the local site, resize to phone widths, take screenshots and read the console. This is how ASCII overflow gets caught | CLI: `npm install -g @playwright/cli@latest`, then `playwright-cli install --skills`. MCP: `claude mcp add playwright -- npx @playwright/mcp@latest` | Free, Apache-2.0 | Playwright's own docs recommend the CLI for coding agents because it uses fewer tokens. Its README says it is not a security boundary, so point it only at localhost |
| [Chrome DevTools MCP](https://developer.chrome.com/docs/devtools/agents/get-started) | Optional | Performance traces, network waterfalls, source-mapped console errors | `claude mcp add chrome-devtools --scope user npx chrome-devtools-mcp@latest`, or its plugin from the `ChromeDevTools/chrome-devtools-mcp` marketplace | Free | Google's official server. Overlaps Playwright for browsing, and is the only option for traces. Add it for the performance phase only |
| [Context7](https://context7.com/docs/overview) | Optional | Current documentation for any library | `npx ctx7 setup --claude`, which signs in and creates a key | Free tier: 1,000 calls a month | Third-party service. With one main framework, the Astro server already covers the need |
| [Vercel web-design-guidelines skill](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) | Optional, for review only | Audits interface code against Vercel's guidelines: focus states, motion, typography, touch | `npx skills add vercel-labs/agent-skills --skill web-design-guidelines` | Free | It downloads its [rule file](https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md) from GitHub on every run, so read that file first. Many rules assume React, Next.js or Tailwind. Not a creative authority |
| GitHub MCP server | Unnecessary | Issues and pull requests from inside Claude | Not recommended | Free | Git and the `gh` command cover a one-person repository. The server needs a token, which is one more credential to protect |
| Community skills for accessibility, performance or SEO | Unnecessary | Checklists of varying quality | Not recommended | Varies | Unreviewed instructions with tool access. Use the real tools, axe and Lighthouse, through the project's own audit skill instead |

The Vercel repository page could not be opened directly. Its details come from the rule file and a mirrored copy of the skill.

A note on syntax: [Claude Code's MCP documentation](https://code.claude.com/docs/en/mcp.md) puts a local server's command after `--`, and some project READMEs leave it out. HTTP servers take `--transport http` and a URL.

### Project skills

Skills live at `.claude/skills/<name>/SKILL.md`. Claude always sees each skill's description and loads the body only when needed, per the [documentation](https://code.claude.com/docs/en/skills.md). Each body stays well under the documented 500-line limit. BUILD_PLAN.md has full drafts of the three project skills, ascii-design-system, blog-authoring and site-quality-audit, and of the hard rules in `CLAUDE.md`.

### What goes where

| Place | Holds | Why |
| --- | --- | --- |
| `CLAUDE.md` | Facts and standing rules: what the project is, commands, versions, the hard limits, where things live | Loaded every session, so it must be short. Anthropic's guidance is under 200 lines; aim for about 60 |
| `.claude/rules/ascii.md` | Whitespace and character rules, scoped by path to art files | Loads only when Claude touches those files, per the [documentation](https://code.claude.com/docs/en/memory.md) |
| Skills | Procedures and long reference | Cost nothing until used |
| `.claude/settings.json` | Permission rules, for example refusing force pushes | Claude can ignore an instruction, but the harness enforces a setting |

### Developer tooling

| Need | Choice | Notes |
| --- | --- | --- |
| Node | 24, pinned in `.nvmrc` | Astro's deploy action defaults to 24. Node 26 became the active long-term line on 28 October 2026; move once Astro's stated support is confirmed |
| Package manager | pnpm 12.23 or later, through Corepack | Safer defaults; the deploy action detects it from the lockfile |
| Editor | VS Code with the Astro and EditorConfig extensions |  |
| Formatting | Prettier with the Astro plugin; `src/ascii/` ignored |  |
| Linting | None at first | Type checking covers most errors at this size |
| Type checking | `astro check` in CI |  |
| Browser tests | Playwright's test runner | Smoke, overflow and policy tests |
| Accessibility | axe-core through Playwright |  |
| Lighthouse | Run against the preview build | Budgets, not scores to show off |
| Visual regression | Manual screenshots at first | Animation must be frozen for stable snapshots |
| Link checking | A crawl of the built site in CI | Check external links weekly, since they fail for unrelated reasons |

That makes about nine direct packages: three that produce the site, `astro`, `@astrojs/rss` and `@astrojs/sitemap`, and six that check it.

## Performance, accessibility and QA plan

The site is held to written budgets that CI can check, plus a short manual list for what only a person can judge. Targets are for lab tests, and none of them promises a perfect score.

### Performance targets

| Measure | Target | Google's "good" line | How to test |
| --- | --- | --- | --- |
| Largest Contentful Paint | 1.8 s or less | 2.5 s | Lighthouse mobile profile on the preview build, then on the live site |
| Interaction to Next Paint | 100 ms or less | 200 ms | DevTools trace while animations run and during a game |
| Cumulative Layout Shift | 0.05 or less | 0.1 | Lighthouse, plus a throttled reload to watch the font swap |
| Total Blocking Time | 50 ms or less | No official line | Lighthouse |
| Home page weight, uncompressed | 250 KB or less | 512KB Club's middle tier | A script that sums the files the page references |
| JavaScript loaded up front, compressed | 15 KB or less |  | Build report |
| Each on-demand module (a game, audio) | 4 KB or less |  | Build report |
| CSS | 15 KB or less |  | Build report |
| Fonts | 75 KB or less in five files; two preloaded |  | Build report |
| Requests on first load | 12 or fewer; zero third-party |  | Network panel; a CI assertion on origins |
| Animation step | Under 2 ms with 4× CPU slowdown; no task over 50 ms |  | DevTools performance panel |
| Waterfall intro | 1.2 s at most; once per visit; page usable underneath; other targets still met with it on | None | Lighthouse run in a fresh session; a timing assertion in Playwright |

The thresholds come from [web.dev](https://web.dev/articles/defining-core-web-vitals-thresholds), which judges them at the 75th percentile of real visits. A personal site may never get enough traffic for field data, so lab numbers are all there will be.

Build speed and visitor speed are separate. At this size any build takes seconds, so all the effort goes into what visitors download.

How the site reaches the targets:

- Astro inlines small stylesheets, so nothing blocks rendering.
- The art font and the regular prose font are preloaded, and fallbacks are matched in size so text does not jump.
- Every drawing's box is reserved in CSS before the font arrives.
- First frames are in the HTML, and animation frames are fetched after first paint.
- Games and audio are fetched only on request.
- Links are prefetched on hover, and native page transitions make moving between pages feel quick.
- Images are rare, compressed, and given explicit dimensions.

### Accessibility: WCAG 2.2 AA

| Requirement | Implementation | Test |
| --- | --- | --- |
| Semantic structure | `header`, `nav`, `main`, `footer`; one `h1` per page; headings in order | axe; read the outline |
| Keyboard | Skip link first; every control reachable; games release keys on Esc | Unplug the mouse and walk every page |
| Visible focus | A 2 px yellow outline with offset on every focusable element | Manual; contrast is 13.2 to 1 |
| Focus not hidden | No sticky header on phones; scroll padding on desktop | Tab through a long article |
| Target size | At least 24 by 24 CSS px; 44 for nav, switches and the game pad | Playwright measures bounding boxes |
| Contrast | Only token colours; the dim colour never carries text | axe; the table in the design section |
| Colour independence | Links underlined; states also change a character, such as `[x]` | Greyscale screenshot |
| Motion | The motion switch; reduced-motion defaults; no flashing | Playwright with reduced motion emulated |
| Links and buttons | Descriptive text; external links marked in text; real `button` elements for actions | axe and a manual read |
| ASCII art | Roles and labels from the ASCII section | Screen reader pass |
| Reflow | No sideways page scroll at 320 px or at 400% zoom | Overflow test at seven widths |
| Text spacing | Prose survives user spacing overrides; drawings have alternatives | Bookmarklet test |
| Language and titles | `lang` set; unique page titles | axe |
| Forms | None, except the hidden command line: a labelled text input that submits nothing | axe; keyboard pass |

### What is automated and what is not

| Check | Automated | Tool | Runs |
| --- | --- | --- | --- |
| Types, content schema, build | Yes | `astro check`, `astro build` | Every push |
| Drawing integrity: equal line lengths, allowed characters, no tabs | Yes | A small script over `src/ascii/` | Every push |
| No sideways scroll at 320, 360, 390, 768, 1024, 1280 and 1920 px | Yes | Playwright | Every push |
| Zero axe violations on each page type | Yes | axe-core through Playwright | Every push |
| Zero console errors and zero policy violations | Yes | Playwright listeners on the preview build | Every push |
| Internal links and assets resolve | Yes | Crawl of the built site | Every push |
| Unknown address shows the custom 404; article loads directly | Yes on preview; once by hand on the live site | Playwright | Every push; after deploy |
| Reduced-motion mode shows static art | Yes | Playwright media emulation | Every push |
| Weight and script budgets | Yes | Build report with thresholds | Every push |
| Lighthouse | Partly | Run against preview; read the trend, not the score | Before each release |
| Chromium, Firefox and WebKit smoke test | Yes | Playwright projects | Every push |
| Keyboard-only walkthrough | No | wobbblefoot | Before each release |
| Screen reader pass | No | Whatever is available: Orca, NVDA, VoiceOver or TalkBack | Before launch; after nav or art changes |
| Art alignment and font rendering on a low-density screen | No | wobbblefoot, by eye | After any art or font change |
| A real iPhone and a real Android phone | No | wobbblefoot | Before launch |
| Slow network with cache disabled | No | DevTools throttling | Before launch |
| Each game: playable by keyboard and by touch, Esc exits, pauses on blur | No | wobbblefoot | When a game changes |

Visual judgement cannot be automated here. A test can prove that a drawing fits, and only wobbblefoot can say whether it looks right.

## Risks, limitations and costs

The biggest risk is scope. An intro, three games, a mascot, a bug hunt and music can easily take time away from the pages people came to read. Money is not a risk, because the whole stack is free.

### Risks

| Risk | Likelihood | Mitigation |
| --- | --- | --- |
| Overbuilding the fun before the content exists | High | Phase order: pages and blog ship first; each fun feature is a separate, optional step with its own budget |
| Design generated by Claude drifts generic or inconsistent | High | Tokens and the design-system skill are the single source of truth; wobbblefoot approves all art; screenshots reviewed at the end of every phase |
| ASCII breaks on phones | High without discipline | The 36-column rule; an overflow test at seven widths in CI |
| Animation drains battery or stutters on cheap phones | Medium | Frame-rate caps; pausing off-screen; one switch; games only on request |
| The intro annoys returning visitors | Medium | Once per visit, 1.2 seconds, skippable at once. Measure it, and cut it if it hurts |
| Pixel font reads poorly at some sizes | Medium | Prototype first; Commit Mono is the fallback |
| Astro upgrade churn | Medium | Pin exact versions and upgrade on purpose. A built static site keeps working without upgrades |
| npm supply chain | Medium | The security section's settings |
| Asset and naming rights: old anime art, game names, font licences | High if ignored | Original art only; original game names and mazes; OFL texts shipped |
| ASCII excludes some users | Medium | Labels, plain-text equivalents, a manual screen reader pass |
| Thin content at launch | Certain | Clear empty states. One or two real posts written before launch would help most |
| Too much script creeps in | Medium | Budgets enforced in CI; games and audio stay on demand |
| The command line and the clue trail grow into a project of their own | Medium | Built last in Phase 9b; each can be cut without touching the rest |
| The visitor line feels invasive | Medium | Two facts at most, nothing sent, a plain colophon note and a "forget me" button |
| No search | Low for now | Tags; add Pagefind near 25 posts |
| Time-bound jokes and taglines age | Low | One data file holds them all |

### Accepted limitations

- **GitHub Pages.** No custom headers, fixed cache lifetimes, a public repository, only the 404 page can be customised, and pushed drafts are visible in the repository.
- **A `meta` policy** cannot block framing or report violations.
- **Native page transitions** do not run in every browser yet. Visitors on those browsers get ordinary navigation.
- **Performance data** comes from the lab only until the site has real traffic.
- **The games are not accessible to everyone.** They are optional, and nothing else depends on them.

### Costs to first release

| Item | Needed? | Cost |
| --- | --- | --- |
| GitHub Pages hosting and Actions on a public repository | Yes | $0 |
| Astro, pnpm, Playwright, axe, Lighthouse, VS Code | Yes | $0 |
| The three fonts | Yes | $0, under the SIL Open Font License |
| Astro Docs server, Playwright, Chrome DevTools MCP | Recommended | $0 |
| Context7 | Optional | $0 within its free tier of 1,000 calls a month |
| Claude Code | Yes, already in use | wobbblefoot's existing plan, plus usage credits for Fable. This is the only real spend. AGENT_TEAM.md sets the spend limit |
| Custom domain | Optional, later | A yearly registration fee; prices not researched |
| Privacy-friendly analytics | Optional, later | Free and paid services exist |

The plan has no backend, database, paid CMS or subscription anywhere.

## Implementation roadmap

Fourteen phases, ordered so that readable pages exist before any game does. Complexity is relative, and there are no time estimates. BUILD_PLAN.md expands each phase into tasks, files, acceptance checks and stop points.

| Phase | Objective | Depends on | Complexity | Main risk |
| --- | --- | --- | --- | --- |
| 1. Repository preparation and backup | Protect V1; create the new home | Nothing | Small | Losing something from V1 |
| 2. Project setup and configuration | A deployable skeleton with every guard rail on, plus three prototypes | 1 | Medium | Tool versions differ from this plan |
| 3. Design direction and tokens | Lock the look before building pages | 2 | Medium | Generic output |
| 4. ASCII component library | Make drawings safe everywhere | 3 | Large | Phone overflow; art quality |
| 5. Navigation and shared layouts | One shell for every page | 3, 4 | Medium | Keyboard and focus gaps |
| 6. Homepage | The main page | 4, 5 | Large | Animation cost; the intro hurting load metrics |
| 7. Blog content model and archive | Publishing by Markdown file | 5 | Medium | A schema too strict or too loose |
| 8. Article template | A page worth reading | 7 | Medium | The policy versus code highlighting |
| 9. Search, RSS and sitemap | Discovery | 7 | Small | Wrong absolute addresses |
| 9b. Arcade and discoveries | The play layer | 6 | Large | Scope creep; keyboard traps |
| 10. Responsive refinement | Every width, real devices | 6 to 9b | Medium | Late surprises on real phones |
| 11. Accessibility and performance testing | Show the targets are met | 10 | Medium | Chasing scores over substance |
| 12. Launch and cut-over | Production cut-over | 11 | Small | Pages source or redirect mistakes |
| 13. Final QA and documentation | Make it maintainable | 12 | Small | Documentation skipped |

Two notes on order:

- Deploy early. Phase 2 already publishes a placeholder, so every later phase is checked on the real host. Phase 12 is the cut-over, not the first deploy.
- Phase 9b can slip without blocking launch. Phases 1 to 9 and 10 to 13 produce a complete site without it.

## Final architecture decision

V2 is built with Astro 7 and plain CSS and published from `wobbblefoot.github.io` with the official action. Three small fonts live in the repository. Every animation, game and sound is an optional layer over pages that work without script. BUILD_PLAN.md records the decisions, and this table records how firm each one is.

| Decision | Choice | Confidence | What would change it |
| --- | --- | --- | --- |
| Framework | Astro 7.4.x, exact version pinned | High | Nothing found. Hugo, if wobbblefoot finds the npm risk unacceptable |
| Language | TypeScript, strict, for config, schemas and scripts | High |  |
| Styling | Token file plus Astro scoped styles. No Tailwind or Sass | High |  |
| Blog authoring | Markdown files in `src/content/blog/`; typed front matter; tags only; a draft flag | High |  |
| Projects | A second collection; index and detail pages; nav entry appears with the first entry | High |  |
| Code highlighting | Built-in Shiki with a theme that matches the palette | Medium | The policy prototype failing, which means class-based highlighting |
| Search | None at launch; Pagefind near 25 posts | High |  |
| RSS and sitemap | `@astrojs/rss` and `@astrojs/sitemap` | High |  |
| Hosting | GitHub Pages user site at the root address | High | A custom domain, which would justify a CDN in front |
| Deployment | GitHub Actions with Astro's action, pinned by SHA | High |  |
| Runtime and packages | Node 24; pnpm 12.23 or later | Medium to high | Astro's stated Node support; npm 12 works as a substitute |
| Fonts | ui's choice. Starting candidates: Departure Mono, Atkinson Hyperlegible Next and Mono, vendored | Medium | ui's direction; the rendering prototype; Commit Mono is a fallback |
| Design direction | ASCII, dark and mostly black and white. ui originates the look, starting from the Night Zine idea | High on ASCII; the look is open | wobbblefoot's sign-off on ui's directions and style guide |
| Motion | One shared clock; CSS and a frame player; one switch | High on approach | The hero's measured cost on a mid-range phone |
| Intro | Once per visit, 1.2 s at most, skippable. A waterfall is the starting idea | Medium | ui's design; its measured effect on load metrics |
| Games | Three original games, on demand, Snake first | Medium to high | Scope; each game can be dropped on its own |
| Mascot | One small original character, unnamed, with an expression sheet. Its look is ui's | High on role | The art itself needs wobbblefoot's approval |
| Hidden command line | Typed commands in the terminal, loaded with the arcade | Medium to high | Scope |
| Delayed visitor line | One line, at most two facts read in the browser; a colophon note and "forget me" | Medium | wobbblefoot's approval of the templates; any privacy concern |
| Mystery trail | Clues lead to command-line codes and the bonus page | Medium | Scope; it is built last and can be cut |
| Links page | `/links/` from the footer: 88x31 buttons, a webring, a guestbook on GitHub | High |  |
| Security | `meta` policy from Astro; no third parties; package cooldown; pinned actions; a passkey on wobbblefoot's account | High |  |
| Claude Code plugins and skills | frontend-design; three project skills; a path-scoped ASCII rule | High |  |
| MCP servers | Astro Docs, which is essential; Playwright; Chrome DevTools only for the performance phase | High |  |
| Testing | Playwright smoke, overflow and policy tests; axe; Lighthouse; drawing lint; link crawl | High |  |

Still needs a prototype or more checking, in order:

1. Departure Mono at 11 and 16.5 px on a low-density screen and on a phone.
2. The security policy with a highlighted code block in a production build.
3. The waterfall intro's effect on Largest Contentful Paint.
4. The hero idle loop on a mid-range Android phone.
5. The raw-text import of drawings under Astro 7's stricter compiler.

Needs wobbblefoot's decision, not research:

- Redirect, museum or retirement for the old address.
- A licence for the new repository's code, and one for wobbblefoot's writing and art.
- Which social links stay public.
- Whether to write a first post before launch.

## Sources and verification notes

Everything below was opened or measured on 30 November 2026 unless marked otherwise.

### The V1 site

- [Live site](https://wobbblefoot.github.io/personal-website-v1/) and [repository](https://github.com/WobbbleFoot/personal-website-v1), cloned read-only at commit `e03fada`.

### Frameworks and platform

- Astro: [current version](https://docs.astro.build/en/upgrade-astro/), [7.0 release](https://astro.build/blog/astro-7/), [v7 upgrade guide](https://docs.astro.build/en/guides/upgrade-to/v7/), [6.0 release](https://astro.build/blog/astro-6), [7.1 release](https://astro.build/blog/astro-710/), [7.4 release](https://astro.build/blog/astro-740/).
- Astro guides: [GitHub Pages deployment](https://docs.astro.build/en/guides/deploy/github), [content collections](https://docs.astro.build/en/guides/content-collections/), [configuration reference](https://docs.astro.build/en/reference/configuration-reference/), [syntax highlighting](https://docs.astro.build/en/guides/syntax-highlighting), [font providers](https://docs.astro.build/en/reference/font-provider-reference/), [building with AI tools](https://docs.astro.build/en/guides/build-with-ai/).
- Other generators: [Eleventy](<https://en.wikipedia.org/wiki/Eleventy_(software)>) and its [rename](https://www.adamdjbrett.com/blog/2026-11-16-getting-started-11ty-build-awesome/), [Hugo releases](https://releasebot.io/updates/hugo), [GitHub Pages' pinned Jekyll](https://pages.github.com/versions).
- Node: [release schedule change](https://nodejs.org/en/blog/announcements/evolving-the-nodejs-release-schedule).
- GitHub: [Pages limits](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits), [creating a Pages site](https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site), [HTTPS on Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/securing-your-github-pages-site-with-https), [secure use of Actions](https://docs.github.com/en/actions/reference/security/secure-use).
- Packages: [pnpm 11.0](https://pnpm.io/blog/releases/11.0), [pnpm 12.0](https://pnpm.io/blog/releases/12.0), [pnpm 12.23.0](https://pnpm.io/blog/releases/12.23.0), [pnpm supply-chain guide](https://pnpm.io/supply-chain-security), [Socket on pnpm and npm 12](https://socket.dev/glossary/pnpm).

### Accessibility and performance

- W3C: [technique H86 for ASCII art](https://www.w3.org/WAI/WCAG22/Techniques/html/H86.html), [Pause, Stop, Hide](https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide).
- [Core Web Vitals thresholds](https://web.dev/articles/defining-core-web-vitals-thresholds).
- [Cross-document view transitions](https://css-tricks.com/cross-document-view-transitions-part-1/).

### Design references and fonts

- [The Monospace Web](https://owickstrom.github.io/the-monospace-web) and [how it was built](https://wickstrom.tech/2024-09-26-how-i-built-the-monospace-web.html).
- [Departure Mono](https://departuremono.com/) and its [repository](https://github.com/rektdeckard/departure-mono). Version 1.500 was measured from it.
- [Ghostty](https://ghostty.org/), with the [extraction of its animation](https://github.com/CommunityPokeOrg/ghostty-ascii-animation) and an [analysis](https://pierce.dev/notes/making-an-ascii-animation).
- [ASCII Play](https://play.ertdfgcvb.xyz/abc.html) and [play.core](https://github.com/ertdfgcvb/play.core).
- [tonsky.me](https://tonsky.me/), [Lynn Fisher](https://lynnandtonic.com/), [Low-tech Magazine](https://solar.lowtechmagazine.com/about/the-solar-website/), [Hundred Rabbits](https://100r.co/site/home.html), [MelonLand](https://melonland.net/), [512KB Club](https://512kb.club/).
- Fontsource packages, version 5.3.0, for [Atkinson Hyperlegible Next](https://fontsource.org/fonts/atkinson-hyperlegible-next/about), [Atkinson Hyperlegible Mono](https://fontsource.org/fonts/atkinson-hyperlegible-mono/about) and the seven comparison fonts.

### Claude Code and tooling

- Claude Code: [skills](https://code.claude.com/docs/en/skills.md), [CLAUDE.md and rules](https://code.claude.com/docs/en/memory.md), [MCP](https://code.claude.com/docs/en/mcp.md), [Anthropic's plugin marketplaces](https://code.claude.com/docs/en/plugins/anthropic-marketplaces.md).
- [Playwright CLI](https://playwright.dev/agent-cli/introduction) and [Playwright MCP](https://github.com/microsoft/playwright-mcp).
- [Chrome DevTools for agents](https://developer.chrome.com/docs/devtools/agents/get-started).
- [Context7 overview](https://context7.com/docs/overview) and its [Claude Code page](https://context7.com/docs/clients/claude-code).
- Vercel's [guideline rule file](https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md).

### Measured directly

- Repository contents, sizes, references and history, from the clone.
- Font file sizes, character widths, line metrics and glyph coverage, read from the font files.
- Contrast ratios, computed with the WCAG formula.
- Characters per viewport, computed from the measured widths.
- Wireframe widths, checked by script.

### Not verified

- wobbblefoot's GitHub profile and Pages settings. The profile page blocks automated reading, and the settings are private.
- The Vercel skill's repository page and the ASCII Play home page. Both refused automated fetches, so the research used the rule file, a mirror and indexed copies.
- Ghostty's page body. The animation details come from third parties, and two sources disagree on its frame rate.
- Astro 7's minimum Node version. Neither the release post nor the upgrade guide states it. Astro 6 required Node 22.
- Whether Hugo or Jekyll have newer releases than those listed.
- The report that Astro's company joined Cloudflare, which comes from a third-party article.
- GitHub Pages' exact cache header. Community reports say ten minutes.
- The maintenance status of ready-made image-to-ASCII converters. That is why the plan specifies a small local script.
- The four accent values. They are provisional until Phase 3 confirms them by eye.
- Commit SHAs for pinning Actions. They must be looked up when the workflow is written.
