# Build plan

This plan turns BLUEPRINT.md into fourteen phases of tasks. Each phase lists its files, its acceptance checks and the points where work stops for approval. None of it has been run yet.

Since 30 November 2026 a four-agent team carries out the plan. The agents are master, ui, platform and qa. Since 2 December 2026 two more agents, researcher and chat, talk with wobbblefoot directly, report to master and build nothing. AGENT_TEAM.md describes the team: the plan gate, the phase loop, the logs, the settings file and the starter prompts.

## How to use this plan

1. Copy this file into the new repository as `docs/BUILD_PLAN.md`.
2. Master opens one phase at a time and runs the phase loop in AGENT_TEAM.md. Each phase's opening instruction goes into master's PHASE n OPEN message as part of the agents' slices.
3. At every stop-and-ask point, the agent asks master. Master brings three kinds of item to wobbblefoot: visual sign-offs, the phase-end go/no-go, and anything that could break the whole site. Master decides the rest and records why in `docs/DECISIONS.md`.
4. wobbblefoot looks at screenshots at 360 and 1280 px before approving a look.
5. Managers commit each finished step on their own branch. Master merges to main only after QA PASS, so any merge can be reverted on its own.

### Ground rules for the agents

These rules are fixed. `CLAUDE.md` repeats them.

1. **Look things up.** Astro is at version 7. Query the Astro Docs server before writing any Astro API. Do not rely on memory of versions 4 or 5.
2. **Dependency changes go through master.** Send master a DEP REQUEST. Install only after master approves it, and master approves only after qa's DEP OK.
3. **No third-party origins.** That means no CDNs, embeds, analytics, remote fonts or remote images.
4. **Never reformat files in `src/ascii/`.** Edit them character by character.
5. **Never invent** personal facts, posts, projects, quotes or achievements. Copy comes only from `src/data/site.ts` and the content folders.
6. **Tokens only.** Colours, fonts and spacing come from `tokens.css`. Components get no new hex values.
7. **Pages work without JavaScript.** Scripts add motion and discoveries. They never deliver content.
8. **All motion obeys the motion switch and reduced-motion settings.** Sound plays only after a click.
9. **Discoveries are never advertised.** Games, sound and bugs get no labels, tooltips or hints beyond what this plan specifies.
10. **Original work only.** No existing characters, game names, mazes, sprites, lyrics or tabs of commercial songs. No images that wobbblefoot did not make.
11. **Keep the budgets.** Script up front is 15 KB, each on-demand module is 4 KB, CSS is 15 KB and the home page is 250 KB.
12. **Commit only on your own branch.** Only master merges and pushes, after QA PASS. Never force-push. Never touch the old `personal-website-v1` repository.
13. **Fix causes.** When a check fails, never weaken the test, the policy or the budget to pass it.
14. **Stop at every stop-and-ask point** and send the question to master.
15. **Prose follows unslop.** Logs, plans, messages, site copy, commit messages and code comments follow `.claude/skills/unslop/SKILL.md`. When a task includes words that people will read on the site, the manager hands it to a writer builder, which loads unslop and humanizer. AGENT_TEAM.md defines the writers.
16. **ui originates the design.** BLUEPRINT's palette values, fonts, wireframes, motion table, art sizes, mascot look and game themes are starting ideas. ui may keep or replace them, and it proposes its own directions in Phase 3 for wobbblefoot's pick. No other agent imposes a design choice. Master and qa check ui's work against the fixed rails in BLUEPRINT's "What is fixed and what is an idea", not against the starting ideas.

### Decisions already made

| Topic | Decision |
| --- | --- |
| Repository and address | New public repository `wobbblefoot.github.io`; site at the root; no `base` |
| Framework | Astro 7.4.x, static output, exact versions pinned |
| Runtime and packages | Node 24 via `.nvmrc`; pnpm 12.23 or later, pinned through Corepack, with `trustPolicy: no-downgrade` |
| Styling | Plain CSS tokens plus Astro scoped styles |
| Design | ASCII, originated by ui. BLUEPRINT's night zine is the starting idea, not the spec |
| Theme | One dark, mostly black-and-white theme. Four accents are available (yellow, pink, blue, red) and used only where needed. Their values and roles are ui's call. No light theme at launch |
| Fonts | ui's choice, vendored and within the font budget. The art font must contain every glyph the art uses. Starting candidates: Departure Mono for art and interface, Atkinson Hyperlegible Next for prose, Atkinson Hyperlegible Mono for code |
| Home sections | About, interests, latest posts, projects and contact, plus somewhere for the arcade to hide. No tech-stack section. The layout is ui's |
| Navigation | Brand plus home, blog, projects, about. The projects link appears with the first entry. The footer links to a links page |
| Blog | Markdown files, typed front matter, tags only, a draft flag. Published by git push. Only wobbblefoot writes posts |
| Projects | A collection with index and detail pages, built in full, empty at launch |
| Intro | Once per visit, 1.2 s at most, skippable, never in front of content. The starting idea is a waterfall of water-like symbols |
| Mascot | One small original character with no name and several expressions. It appears in empty states and errors. Its look is ui's |
| Games | Three original hidden games: Snake, a maze chase and a rock shooter. Their themes are ui's. The starting idea hides them in a hero terminal, opened from its cursor |
| Sound | Synthesised only. It stays off until someone finds and clicks a hidden control |
| Command line | A hidden typed command line. Codes open the games, sound, the bonus page and clue answers. Navigation never needs it |
| Visitor line | Once per visit, late, the status line says one short thing built from at most two facts read in the browser. Nothing is sent. The colophon explains it and has a "forget me" button |
| Mystery trail | Clues across the site lead to command-line codes and the bonus page. Built last, can be cut |
| Links page | `/links/`, from the footer: an own 88x31 button, friends' buttons copied locally, a webring with static links, and a guestbook on GitHub Discussions |
| Bug hunt | Seven hidden bugs. The counter appears after the first catch |
| Pointer | Optional. If ui keeps the idea, an original pointer set in CSS with system fallbacks |
| Images | A local script converts images that wobbblefoot supplies into ASCII |
| Search | Deferred |
| Old site | wobbblefoot still has to choose: redirect, museum or retire |
| Live site | Every QA-passed merge deploys from Phase 2 on. Until Phase 12 the site shows a quiet "under construction" line and carries `noindex` |

### Stop-and-ask points

Agents send these to master. Master passes visual sign-offs and anything that could break the whole site to wobbblefoot.

| When | What needs approval |
| --- | --- |
| Phase 1 | The old-address option; licences for code and content |
| End of Phase 2 | The three prototype verdicts; any tool version that differs from this plan; the first push |
| Phase 3 | First ui's two or three design directions, for wobbblefoot's pick. Then the style-guide screenshots, any pointer art, and the accent values and roles |
| Throughout Phase 4 | Every drawing ui proposes |
| End of Phase 6 | Homepage screenshots and a recording of the intro |
| Phase 7 | Front-matter fields and tag naming |
| Phase 9 | The links page: wobbblefoot's 88x31 button, the friends' buttons, the webring and the guestbook Discussion |
| Phase 9b | The arcade shell, then each game before the next begins; game titles; the command list; the visitor-line templates; every clue |
| Phase 12 | The cut-over itself |

## Files that steer the agents

Master writes these files before any site code. The skills and the team rules in `CLAUDE.md` go in during Phase 0, which AGENT_TEAM.md describes. The rest of `CLAUDE.md` and `.claude/rules/ascii.md` go in during Phase 2. They are drafts that wobbblefoot can edit.

### `CLAUDE.md`

Every session loads this file, so it holds only facts and standing rules.

```markdown
# wobbblefoot.github.io

Personal site and blog for wobbblefoot. Static Astro 7 site on GitHub Pages.
The design is dark, black and white, and drawn in ASCII. The site is fast,
collects nothing, and hides a few games.
The phase plan is docs/BUILD_PLAN.md. Follow it and stop where it says stop.
The team process is docs/AGENT_TEAM.md, and the research is docs/BLUEPRINT.md.
These replace the global new-project protocol and build loop for this repo:
BLUEPRINT is the design doc, the ascii-design-system skill is the design
system, and docs/DECISIONS.md is the decision log.

## Commands
- pnpm dev          local server
- pnpm build        type check, then production build to dist/
- pnpm preview      serve dist/. The security policy applies only here.
- pnpm test         Playwright: smoke, overflow, a11y, policy, intro, arcade
- pnpm lint:ascii   validate every file in src/ascii/

## Stack
Astro 7.4.x, TypeScript strict, plain CSS, pnpm 12.23+, Node 24.
No UI framework. No Tailwind. No runtime dependencies.
Change the stack only through a DEP REQUEST to master.

## Before writing Astro code
Query the astro-docs MCP server. Astro 7 differs from older versions:
- the Rust compiler treats unclosed tags and bad nesting as build errors
- whitespace between inline elements follows JSX rules
- Markdown has a new default processor, and remark plugins need opting in
- content config lives in src/content.config.ts, and Zod comes from astro/zod

## Hard rules
1. Dependency changes go to master as a DEP REQUEST. Install only after approval.
2. No third-party origins of any kind.
3. Never reformat files in src/ascii/. See .claude/rules/ascii.md.
4. Never invent facts, posts or projects. Copy lives in src/data/site.ts.
5. Colours, fonts and spacing come only from src/styles/tokens.css.
6. Pages must be complete with JavaScript off.
7. All motion obeys the motion switch and prefers-reduced-motion.
8. Sound plays only after a click. Discoveries are never advertised.
9. Original art, names and melodies only.
10. Commit only on your own branch. Only master merges and pushes, after QA PASS. Never force-push.
11. Prose follows .claude/skills/unslop/SKILL.md. That covers logs, plans,
    messages, site copy, commit messages and code comments.
12. ui originates the design. BLUEPRINT's design sections are starting
    ideas. Its "What is fixed and what is an idea" lists the rails.

## Budgets (CI enforces)
script up front 15 KB gz | on-demand module 4 KB gz | CSS 15 KB
home page 250 KB raw | fonts 75 KB in 5 files
art: column limits in the ascii-design-system skill

## Where things live
src/ascii/         drawings as .txt: wide, narrow, frames
src/components/    about sixteen Astro components. Add one only when needed.
src/content/       blog/ and projects/ Markdown
src/data/site.ts   all site copy, nav, links, status messages
src/data/links.ts  88x31 buttons, webring, guestbook entries
src/scripts/       motion.ts, eggs.ts, audio.ts, games/
src/styles/        tokens.css, base.css, prose.css, ascii.css
tests/             Playwright specs and the ASCII lint

## Skills
ascii-design-system   any art, art component or token work
blog-authoring        adding or editing posts and projects
site-quality-audit    before any deploy, or on request
unslop                writing rules. The session-start hook loads them.
Other skills per agent: docs/AGENT_TEAM.md, "Skills by agent".
The Skill() deny rules in settings block global skills that clash with
this stack. Where any skill disagrees with this file, this file wins.

## Done means
Build passes, tests pass, no new console or policy errors,
checked at 360 px and 1280 px, budgets intact.
```

### `.claude/rules/ascii.md`

This rule is path-scoped. Claude loads it only when it works on art files, so it costs nothing elsewhere.

```markdown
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
```

### `.claude/settings.json`

The settings file is in AGENT_TEAM.md under "Settings sketch". wobbblefoot writes it in Phase 0, and only wobbblefoot changes it.

### Claude Code add-ons to set up first

wobbblefoot runs these after checking each one against its official page. None has been run yet.

| Add-on | Command to verify | Why |
| --- | --- | --- |
| Astro Docs server | `claude mcp add --transport http astro-docs https://mcp.docs.astro.build/mcp` | Current Astro 7 documentation |
| Playwright | `npm install -g @playwright/cli@latest`, then `playwright-cli install --skills` | Screenshots and checks at phone widths |
| Chrome DevTools MCP | Add only for Phase 11 | Performance traces |

## The project skills

Each skill is a folder under `.claude/skills/` with a `SKILL.md`. Claude always sees the description and loads the body only when the task matches. The three drafts below are complete. Phase 0 adds every other skill the agents use, as "Skills by agent" in AGENT_TEAM.md lists.

### `ascii-design-system/SKILL.md`

```markdown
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
```

The same folder holds two supporting files. `glyphs.md` is the allow-list with code points. `tokens.md` starts as BLUEPRINT's starting palette, and ui replaces it with the approved tokens after Phase 3.

### `blog-authoring/SKILL.md`

```markdown
---
name: blog-authoring
description: How to add or edit blog posts and project entries on this site, covering file naming, front matter, tags, drafts, code blocks, images and the pre-publish checklist. Use when creating or changing anything in src/content/.
---

# Blog and project authoring

## Who writes
Only wobbblefoot writes posts. Never draft, extend or publish a post unprompted.
Never invent experiences, opinions or facts for wobbblefoot.

## A new post
1. Create src/content/blog/YYYY-MM-DD-short-slug.md
2. Front matter:
   - title         required, 80 characters at most
   - description   required, 20 to 160 characters, one sentence
   - pubDate       required, YYYY-MM-DD
   - updatedDate   optional
   - tags          0 to 5, lowercase, hyphenated
   - draft         true until ready
   - cover         optional, name of a drawing in src/ascii/
   - coverAlt      required when cover is set
3. Write the body in Markdown. Start headings at ##.
   The layout sets the single h1 from the title.

## Conventions
- Tags: reuse an existing tag before creating one. List current tags first.
- Code blocks always name a language. Use text for output and ascii for drawings.
- Keep code lines to 72 characters where possible.
- Images must be wobbblefoot's. Convert them with tools/img2ascii.mjs or put
  the file in src/assets/. Alt text is required either way.
- Internal links are root-relative with a trailing slash, such as /blog/slug/.
- External links are plain Markdown. The layout adds rel attributes.
- A pushed draft is public in the repository. Remind wobbblefoot.

## A new project
Create src/content/projects/slug.md with title, summary, status, started,
and optional repo, live, stack, featured, draft.
The body is optional. A detail page is generated only when there is a body.
The projects nav link and home section appear once one entry exists.

## Before publishing
- [ ] draft is false
- [ ] pnpm build passes. Schema errors are build errors.
- [ ] Page checked at 360 and 1280 px
- [ ] The description reads well on its own, because the feed and search results show it
- [ ] No private information and no secrets in code samples
- [ ] wobbblefoot has read the final text
```

### `site-quality-audit/SKILL.md`

```markdown
---
name: site-quality-audit
description: Runs the full quality audit for this site, covering build, types, ASCII lint, overflow at seven widths, accessibility, security-policy violations, console errors, links, budgets, the intro and the arcade. Use before any deploy or when asked to audit, QA or check the site.
---

# Site quality audit

Run the steps in order. At the first failure, stop, report it, fix the cause and restart.

1. pnpm install --frozen-lockfile
2. pnpm lint:ascii
3. pnpm build, which includes astro check
4. pnpm preview, then pnpm test against it:
   - smoke: every route returns 200, and an unknown route shows the custom 404
   - overflow: no horizontal scroll at 320, 360, 390, 768, 1024, 1280, 1920
   - a11y: zero axe violations on home, archive, article, projects, 404
   - policy: zero securitypolicyviolation events and zero console errors
   - origins: every network request is same-origin
   - motion: with reduced motion emulated, nothing animates
   - intro: plays once per session, ends within 1.2 s, any key removes it,
     and is absent with reduced motion
   - arcade: opens from the cursor, Esc closes it, focus returns to the cursor
   - hidden: no visible text on any page names the games, sound or bug hunt
5. Check budgets from the build report against CLAUDE.md.
6. Run Lighthouse mobile on /, /blog/ and one article. Record LCP, CLS, TBT.
7. Check that new prose in the diff follows .claude/skills/unslop/SKILL.md.
8. Report a table of check, result and evidence.
9. List the manual checks in checklist.md that still need wobbblefoot.

Never change a test, a budget or the policy to make this pass.
Never deploy. Report and wait.
```

Its `checklist.md` holds the manual checks: a keyboard walkthrough, a screen reader pass, two real phones, a slow network, a low-density screen, and each game by keyboard and by touch.

## Phase 1: Repository preparation and backup

**Goal.** Protect V1 and create an empty, hardened home for V2. The setup session in SETUP_PROMPT.md runs these steps with `gh` during Phase 0. It shows each command and waits for wobbblefoot's yes. Step 5, account security, stays manual.

**Tasks**

1. In `personal-website-v1`, create a tag named `v1-final` on the current head, which was commit `e03fada` at the audit. Download a zip as an offline copy.
2. Choose what happens to the old address: redirect, museum or retire. Do not act yet.
3. Create a public repository named `wobbblefoot.github.io`, all lowercase, with default branch `main`.
4. In its Settings, Pages, set Source to GitHub Actions.
5. On the account, turn on a passkey or hardware-key second factor. Review authorised apps and personal access tokens, and delete any that look unfamiliar.
6. On the new repository, turn on Dependabot alerts, secret scanning and push protection.
7. Add a ruleset on `main` that blocks force pushes and deletion.
8. Choose licences: one for code, and one statement for wobbblefoot's writing and art.
9. Clone the repository and copy this plan into it as `docs/BUILD_PLAN.md`, with BLUEPRINT.md and AGENT_TEAM.md beside it.

**Do not** delete or edit anything in the V1 repository.

**Acceptance**

- [ ] The `v1-final` tag is visible on GitHub and V1 still loads.
- [ ] The new repository exists, is public, and shows Pages source "GitHub Actions".
- [ ] The ruleset is active, and a test force push is rejected.
- [ ] `docs/BUILD_PLAN.md` exists locally.

**Stop and ask.** None. wobbblefoot records these decisions in `docs/DECISIONS.md`.

## Phase 2: Project setup, configuration and prototypes

**Goal.** A deployable skeleton with every guard rail on, plus written answers to the three open technical questions.

**Before starting.** Node 24 and Corepack are installed. Corepack fetches the pinned pnpm. The Astro Docs server and Playwright are set up in Claude Code. frontend-design is a local skill copy in ui's worktree, so the plugin is not needed.

**Opening instruction.** "Read CLAUDE.md and Phase 2 of docs/BUILD_PLAN.md. Use the astro-docs server to confirm the current commands and option names. List anything that differs from the plan, then wait."

**Tasks**

1. Print `node -v` and `pnpm -v`. Look up the current Astro version and the Node version it requires. Record all of it in `README.md`.
2. Scaffold Astro in the repository root with the emptiest official template and strict TypeScript. Delete all sample content.
3. In `package.json`, set exact versions with no ranges, a `packageManager` field that pins pnpm 12.23 or later, and the scripts `dev`, `build`, `preview`, `test`, `lint:ascii` and `format`. The `build` script runs the type check first.
4. Add `pnpm-workspace.yaml` with a minimum release age of three days and `trustPolicy: no-downgrade`. Allow install scripts only for packages that fail without them, and ask first. pnpm 12 rejects misspelled keys, so a clean install also proves the file is correct.
5. Add `.nvmrc`, `.editorconfig`, `.gitattributes`, `.prettierignore` and `.gitignore` from the appendix.
6. Write `astro.config.mjs` with `site`, `trailingSlash: 'always'`, `build.format: 'directory'`, the sitemap integration, `security.csp`, hover prefetch, and the fonts configuration with local files. Confirm every option name in the documentation.
7. Vendor the fonts into `src/assets/fonts/`: Departure Mono 1.500; Atkinson Hyperlegible Next regular, bold and italic; Atkinson Hyperlegible Mono regular. Put each OFL text in `public/licenses/`. wobbblefoot downloads the files or approves the source.
8. Write the rest of `CLAUDE.md` and `.claude/rules/ascii.md` from the drafts above. Check that the Phase 0 skills match their drafts.
9. Write `.github/workflows/deploy.yml` from Astro's guide. Pin each action to a full commit SHA, with the version in a comment. Look the SHAs up and never guess them.
10. Write `.github/workflows/ci.yml` for pull requests. It runs a frozen install, the ASCII lint, the build and the tests, with read-only permissions and no secrets.
11. Write `.github/dependabot.yml` for npm and for GitHub Actions, weekly, with a cooldown. Confirm the key names in GitHub's documentation.
12. Add a placeholder `src/pages/index.astro` and `src/pages/404.astro` on a bare `BaseLayout`. The placeholder carries the "under construction" line and `noindex`.
13. Set up Playwright with Chromium, Firefox and WebKit against `pnpm preview`. Add the smoke, overflow and policy-listener specs.
14. **Prototype A, fonts.** Build a page that shows Departure Mono at 11, 16.5 and 22 px with a box-drawing sample, plus both Atkinson faces. Screenshot it at 360 and 1280 px, at normal and double pixel density.
15. **Prototype B, policy and code.** Build a Markdown page with a fenced code block. Build, preview and count policy violations for three setups: default highlighting, attribute-level inline styles allowed, and class-based highlighting.
16. **Prototype C, raw text.** Import a `.txt` drawing that contains braces, angle brackets and backslashes. Confirm it renders character for character.
17. Write each verdict in `docs/DECISIONS.md`.
18. After QA PASS and wobbblefoot's approval of the first push, master merges and pushes, which deploys the placeholder.

**Do not** add any dependency beyond `astro`, `@astrojs/rss`, `@astrojs/sitemap`, `@astrojs/check`, `typescript`, `prettier`, `prettier-plugin-astro`, `@playwright/test` and `@axe-core/playwright` without a DEP REQUEST.

**Acceptance**

- [ ] `pnpm build` and `pnpm test` pass locally.
- [ ] The placeholder is live at `https://wobbblefoot.github.io/` over HTTPS.
- [ ] A made-up address shows the placeholder 404 page.
- [ ] View source shows the policy `meta` tag. The network panel shows only same-origin requests.
- [ ] `docs/DECISIONS.md` holds three prototype verdicts with screenshots.
- [ ] Every `uses:` line in both workflows carries a 40-character SHA.
- [ ] The deploy action installs from the pnpm 12 lockfile without errors.

**Stop and ask.** Any version or option that differs from this plan, the font verdict, the policy verdict, and the first push.

## Phase 3: Design direction and tokens

**Goal.** ui originates the look. It proposes directions, wobbblefoot picks one, and ui locks it in one token file and a private style-guide page before any real page exists.

**Opening instruction.** "Read Phase 3, BLUEPRINT's design sections as starting ideas, and the ascii-design-system skill. Propose directions first, then build tokens and the style guide. No site pages."

**Directions first.** Before the tasks below, ui proposes two or three ASCII directions as development-only pages.
- Each fits on one or two screens and shows a palette, type, one drawing, a sample of the home page's first screen and a sample of a post.
- One may build on the night zine starting idea. At least one must be ui's own.
- Every direction keeps the fixed rails in BLUEPRINT.
- Stop and ask for wobbblefoot's pick. The tasks below then use the chosen direction.

**Tasks**

1. `src/styles/tokens.css`:
   - Colours from the chosen direction. BLUEPRINT's starting palette: `--c-base #0A0A0A`, `--c-surface #161616`, `--c-text #EDEDED`, `--c-muted #A3A3A3`, `--c-dim #6E6E6E`, `--c-line #2A2A2A`, `--c-yellow #F6D04D`, `--c-pink #F0AABA`, `--c-blue #48669A`, `--c-blue-text #6281B6`, `--c-red #D6404A`, `--c-red-text #DA515A`.
   - The four accents are available and used only where needed. Keep each one used as text at 4.5 to 1 or more on `--c-surface`, and record the final values and roles in `docs/DECISIONS.md`.
   - `color-scheme: dark` on the root.
   - Font families as variables for art, prose and code, each with a system fallback.
   - A type scale from the chosen direction. Starting idea: prose 18 px at 1.6; art 11 px; interface 16.5 px; display 22, 33 and 44 px.
   - Cell units: one character wide, and 14/11 of the font size tall.
   - Durations of 200, 400, 600 and 1200 ms, and one easing curve.
   - Corner style, and a focus-ring token.
2. `src/styles/base.css`: a small reset; body; selection, link and focus styles from the chosen direction, with links underlined and a focus ring at 3 to 1 or more; the skip link; native page transitions wrapped in a no-reduced-motion query.
3. If the direction has a custom pointer: draw an original arrow, hand and I-beam at 32 by 32 px in `src/assets/cursors/`. Apply them with CSS and system fallbacks. Switch back to system pointers in forced-colours mode.
4. `src/styles/prose.css`: a 66-character measure in the reading face, then headings, lists, quotes, `mark`, tables, inline code and images in the chosen direction's style. Starting idea: a yellow ASCII marker on headings, a yellow ASCII bar on quotes, and `mark` in pink.
5. `src/styles/ascii.css`: the grid rules and the container-query swap between wide and narrow art.
6. A style-guide page that exists only in development. It shows every token, the type scale, links, buttons, focus states, the pointers, a sample drawing and a code block.
7. Use the frontend-design skill to critique the page. It may rearrange and refine. It may not add colours, fonts or sizes outside the approved direction.

**Do not** build the homepage. Gradients, shadows, rounded cards and glow aren't part of the starting idea. A direction that wants them says why, and wobbblefoot decides.

**Acceptance**

- [ ] The style guide renders with zero axe violations.
- [ ] A greyscale screenshot still reads as a finished page.
- [ ] The signature accent, if there is one, stays a highlight: well under 5% of the screenshot.
- [ ] Every accent used as text passes 4.5 to 1 on base and surface.
- [ ] Any custom pointer shows correct hotspots and switches back to the system pointer in forced-colours mode.
- [ ] The style guide is absent from the production build.

**Stop and ask.** Twice. First, the two or three directions, for wobbblefoot's pick. Then screenshots of the style guide at 360 and 1280 px, any pointer drawings, and the accent values and roles. Do not continue without approval.

## Phase 4: ASCII component library

**Goal.** Make drawings safe to use anywhere. This phase builds validated files, a static component, an animated component, the mascot and the first approved art.

**Opening instruction.** "Read Phase 4 and load the ascii-design-system skill. Build the lint script and components first. Offer each piece of art as options and wait for a choice on each one."

**Tasks**

1. `tools/lint-ascii.mjs`, wired to `pnpm lint:ascii`. For every file in `src/ascii/` it checks:
   - equal line length within each drawing or frame;
   - only allow-listed characters, and no tabs;
   - the column limits from the ascii-design-system skill, for `.wide.txt` and `.narrow.txt`;
   - frames separated by a line containing only `===`, all the same size.
2. `AsciiArt.astro` takes a drawing name and either a `label` or a `decorative` flag. It imports the wide and narrow text, counts columns and rows at build time, and writes them as CSS variables so the box is reserved.
3. `FrameRule.astro` is a real `h2` with an `id`. The starting idea shows it as `#n name ()` followed by a rule that stretches with CSS.
4. `src/scripts/motion.ts` holds one shared clock and a frame player. It pauses for hidden tabs, off-screen drawings, reduced motion and the motion switch. The switch calls its public `setMotion(on)`.
5. `AsciiAnim.astro` renders the first frame as static text. It fetches the remaining frames from the site after the page is idle. Attributes set the frame rate and whether it loops.
6. `Mascot.astro` renders the neutral expression. A small function, `mascot.show(name, ms)`, swaps in an expression from the sheet and then returns to neutral.
7. First art, one piece at a time, each offered as two or three options. ui decides the pieces and their sizes within the column limits. The starting list:
   - the wordmark, in wide and narrow versions;
   - the mascot's expression sheet;
   - section dividers, including one playable tab-style divider with an original riff;
   - the bugs for the bug hunt;
   - a frame for wherever the games live;
   - the intro's artwork.
8. `tools/img2ascii.mjs`, for local use only. It takes an image, a column count and a crop, and writes wide and narrow text files. Send a DEP REQUEST before adding an image library as a development dependency.
9. A development-only gallery page that lists every drawing in both sizes.
10. Tests: the overflow spec runs over the gallery, and an accessibility spec checks that each drawing has a label or is hidden.

**Do not** draw any existing character, logo or sprite. Do not name the mascot. Do not paste drawings into component markup.

**Acceptance**

- [ ] `pnpm lint:ascii` passes, and fails on a deliberately broken file.
- [ ] The gallery shows every drawing with no sideways scroll at 320 px.
- [ ] With reduced motion emulated, every animation shows its first frame only.
- [ ] With JavaScript off, every drawing still appears.
- [ ] `docs/DECISIONS.md` records wobbblefoot's approval of each piece of art.

**Stop and ask.** After the components, and after every single drawing.

## Phase 5: Navigation and shared layouts

**Goal.** One shell that every page uses. All copy lives in one data file, and every control works by keyboard.

**Tasks**

1. Build `src/data/site.ts` from the content inventory in the appendix. Components hold no hard-coded copy.
2. `BaseLayout.astro` holds `html` with `lang`, the head through `SeoHead`, font loading, a referrer `meta`, the skip link, header, `main` and footer. A tiny inline script sets the motion preference on the root before first paint.
3. `SiteHeader.astro` holds the brand, which links home, and the nav from `site.ts` with `aria-current`. The projects link appears only when the collection has an entry. The starting idea for the brand is the prompt `wobbblefoot@internet:~$`, with a cursor that stops blinking after five seconds.
4. `StatusLine.astro` holds one status message and the motion button with `aria-pressed`. It keeps two empty, hidden slots, for the bug counter and the delayed visitor line. The mascot and a small red live dot are starting ideas for what else sits there. Anything decorative is hidden from assistive technology and stays still under reduced motion.
5. `SiteFooter.astro` holds RSS, the colophon, the links page, the V1 link if chosen, and a way to replay the intro. It leaves room for quiet items that do nothing until Phase 9b. The starting idea is `return 0;`, a tab divider, a dim note-glyph button and one bug.
6. `SeoHead.astro` holds the title pattern, description, canonical address, Open Graph tags, one static share image, feed autodiscovery and an optional `noindex`.
7. `ErrorNotice.astro` shows the mascot with a chosen expression, one plain sentence and one action. A small helper lets scripts show it when a load fails.
8. `EmptyState.astro` is a framed message with the mascot. The blog, tag and projects pages use it.
9. `src/pages/404.astro` shows `ErrorNotice` with the shrug, links home and to the blog, and the terminal.
10. `src/pages/colophon.astro` covers how the site is made, fonts and licences, an accessibility statement, the "now spinning" line, the V1 link, and an empty privacy section that Phase 9b fills in.

**Do not** add a hamburger menu, a sticky header on phones, or icon-only links.

**Acceptance**

- [ ] Zero axe violations on the placeholder home page, 404 and colophon.
- [ ] The tab order is skip link, brand, nav, page content, footer. Focus is always visible.
- [ ] The header fits in one or two rows at 320 px with no overflow.
- [ ] The motion button toggles, keeps its state across pages, and starts off under reduced motion.
- [ ] Canonical addresses are absolute and end with a slash.

**Stop and ask.** Screenshots of the header, status line and footer at 360 and 1280 px.

## Phase 6: Homepage

**Goal.** The main page: hero, terminal, intro and four sections. It loads fast and is complete without script.

**Opening instruction.** "Read Phase 6. Build in this order: static hero and sections, then the terminal idle loop, then the intro. Measure after each."

**Tasks**

1. **Hero.** An `h1` whose accessible text is the name and whose visible face is the wordmark. Taglines come from `site.ts`. Two plain links: read the blog, and see projects.
2. **Where the arcade hides.** `Arcade.astro` in idle form only, wherever ui's design puts it. The starting idea is a framed terminal in the hero with a short idle loop of 24 frames at most. The way in is not rendered yet.
3. **Hero background, optional.** The starting idea is a slow procedural starfield in the dim colour, desktop only. Drop any background that costs more than 2 ms a frame under 4× slowdown.
4. **Sections.** A real `h2` heads each one: about, interests, blog, projects when entries exist, and contact. The starting idea styles them as stack frames with `FrameRule`, from `#0 about ()` to `#4 contact ()`.
5. **About.** wobbblefoot's own introduction. If it is not written yet, show a visible TODO in development and render nothing in production. Set the quote as a pull-quote.
6. **Interests.** Three items from `site.ts`. Each has a small drawing that animates on hover, on focus or when it first comes into view.
7. **Latest posts.** The three newest posts, or the empty state.
8. **Contact.** The contact line and links with text labels. External links say so in text and carry `rel="noopener noreferrer"`.
9. **The intro.** ui designs it. The fixed parts:
   - once per session, 1.2 s at most, removed by any input;
   - absent without JavaScript, under reduced motion, with the motion switch off, and on every other page;
   - never pushes LCP past its target.

   The starting idea is the waterfall:
   - A few lines of inline script in the head run before first paint. They add an `intro` class only when this is the home page, the session flag is unset and motion is allowed. Then they set the flag.
   - With the class present, a fixed, full-viewport layer holds one block of water characters, built once to fit the viewport. Assistive technology does not see it, and it ignores pointer events.
   - One CSS animation moves the layer down by its own height in 1.2 s at most, speeding up as it goes. Its top edge is the ragged waterline with the yellow strip.
   - The layer is removed when the animation ends, or at once on any key, click, tap or scroll.
   - `replay intro` in the footer clears the flag and plays it again.
   - There is no intro without JavaScript, under reduced motion, with the motion switch off, or on any other page.
10. **Measure.** Run Lighthouse mobile on the preview build in a fresh session, with and without the intro. Record LCP, CLS and TBT in `docs/DECISIONS.md`.

**Do not** show any play button, sound switch or bug counter. Do not add a tech-stack section. Do not write the about text.

**Acceptance**

- [ ] With JavaScript off, the page is complete and reads top to bottom.
- [ ] LCP is 1.8 s or less and CLS is 0.05 or less, with the intro on.
- [ ] The intro plays once per session, ends within 1.2 s, and any input removes it.
- [ ] No sideways scroll at any of the seven widths.
- [ ] Script loaded up front is within 15 KB compressed.
- [ ] Every string on the page comes from `site.ts` or the content folders.

**Stop and ask.** Screenshots at 360 and 1280 px, a screen recording of the intro on a phone-sized viewport, and the measured numbers.

## Phase 7: Content model, blog archive and projects

**Goal.** Publishing a post or a project means adding one Markdown file. Wrong front matter fails the build with a clear message.

**Opening instruction.** "Read Phase 7 and load the blog-authoring skill. Confirm the content collection API with the astro-docs server before writing the config."

**Tasks**

1. `src/content.config.ts` with the `blog` and `projects` collections from the content model in BLUEPRINT.md. Confirm the loader options, the Zod import path, and how to strip the date from a file name when generating the entry id.
2. Add the rule that `coverAlt` is required whenever `cover` is set.
3. One file, `src/content/blog/2026-01-01-sample-elements.md`, with `draft: true` and a title that says it is a sample. It contains every Markdown element for testing and is never published.
4. `src/lib/posts.ts` returns only published posts in production, newest first. It numbers issues by date order, takes reading time from the raw body, builds a tag index, and finds related posts by shared tag.
5. `src/pages/blog/index.astro` shows the masthead drawing and the posts grouped by year. Each post gets one row with its issue number, a `time` element, the linked title, reading time and tags. Tag links work as the filter. The page also has the empty state.
6. `src/pages/blog/tags/[tag].astro` builds one static page per tag in use.
7. `src/pages/projects/index.astro` shows a card per project with title, summary, status in words, stack labels and links. It also has the empty state.
8. `src/pages/projects/[id].astro` is generated only for projects that have body text.
9. The home page's projects section and the nav link both read the collection length.
10. Tests: the sample draft is absent from `dist/`; the archive shows the empty state when no published posts exist; a tag page exists only for tags in use.

**Do not** write real posts or projects. Do not add categories. Do not add search.

**Acceptance**

- [ ] A deliberately wrong date in front matter fails `pnpm build` with a message that names the file and field.
- [ ] The sample draft renders in development and is absent from the production build.
- [ ] With zero published posts, the archive and the home section show the empty state with the mascot.
- [ ] With zero projects, the nav has no projects link and the home page has no projects section. `/projects/` shows its empty state.
- [ ] Adding one test project file makes the link and section appear with no other change. Remove the test file afterwards.

**Stop and ask.** Confirm the front-matter fields and tag naming before building pages on them.

## Phase 8: Article template

**Goal.** An article page that reads well at 320 px and at 1280 px. ASCII frames the prose and never gets in its way.

**Tasks**

1. `PostLayout.astro` shows a back link to the archive, the issue number, the `h1`, published and updated dates, reading time and tags.
2. `Toc.astro` appears only for posts with three or more sections. It is a native `details` element on narrow screens and a side panel from about 1100 px.
3. Prose styles: 18 px text, 1.6 line height, a 66-character measure, and wide spacing around headings.
4. Code blocks get a frame in the site's style with the language or file name. A long line scrolls inside the block, and the block is reachable by keyboard. A few lines of script add a copy button.
5. Highlighting follows the Prototype B verdict, in the approved palette. The starting idea is mostly greyscale, with yellow and pink for two token types only.
6. Headings get anchor links that show on hover and on focus.
7. A reading-progress bar built as a CSS scroll-driven animation. Browsers without support show nothing.
8. Previous and next links by date, up to two related posts, and a tab-style divider before them.
9. Per-post metadata: description, canonical address and article dates.
10. Check every element in the sample draft: headings, lists, quotes, tables, images, inline code, long code lines and a wide table.

**Do not** set body text in monospace or put a frame around prose.

**Acceptance**

- [ ] The sample reads well at 320 and 1280 px. wobbblefoot judges this from screenshots.
- [ ] A 200-character code line scrolls inside its block, and the page does not scroll sideways.
- [ ] Zero axe violations and zero policy violations on the preview build.
- [ ] Heading order is correct, and each heading has a working anchor.
- [ ] With JavaScript off, everything except the copy button works.

**Stop and ask.** Screenshots of the sample article at both widths.

## Phase 9: Search, RSS and sitemap

**Goal.** Readers and search engines can find posts. Search stays deferred.

**Tasks**

1. `src/pages/rss.xml.ts` uses `@astrojs/rss` to list published posts with descriptions and absolute links built from `site`.
2. Feed autodiscovery in `SeoHead`.
3. The sitemap integration, filtered to leave out `/secret/` and development-only pages.
4. `public/robots.txt` that points to the sitemap.
5. `noindex` on the 404 and bonus pages.
6. A note in `README.md`: add Pagefind when the archive passes about 25 posts.
7. **The links page.** `src/pages/links.astro` and `src/data/links.ts`, linked from the footer and not from the main nav:
   - wobbblefoot's own 88x31 button, drawn by ui, with the HTML to copy;
   - friends' buttons, copied into the site with permission and never hotlinked;
   - webring previous and next links as plain static links, with no ring scripts;
   - a link to the guestbook's GitHub Discussion, with entries wobbblefoot approves copied onto the page by hand.

   Until wobbblefoot names a ring, friends or a Discussion, each part shows a short empty state. Nothing is invented.

**Acceptance**

- [ ] `/rss.xml` passes a feed validator, and every link in it is absolute.
- [ ] `/sitemap-index.xml` lists only canonical, public pages.
- [ ] No search code or dependency exists.
- [ ] `/links/` makes no third-party request, and every button image is served from the site.

**Stop and ask.** The links page: wobbblefoot's button, the friends' buttons, the webring and the guestbook Discussion.

## Phase 9b: Hidden arcade and discoveries

**Goal.** The play layer. Visitors who never look for it never see it, download it or trip over it.

The phase has ten independent steps. Finish, test and get approval for each step before starting the next. Any step can be dropped without affecting the rest of the site.

**Opening instruction.** "Read Phase 9b. Build step A only. Nothing on any page may advertise the arcade. Stop when A passes its checks."

### Step A: the arcade shell

1. Add the cursor button to `Arcade.astro`. It is a real `button` that looks like the terminal's blinking cursor. Its accessible name says what it does, and it has a clear focus ring.
2. Clicking the button, or typing a classic cheat-code key sequence anywhere, replaces the idle loop with a three-item menu inside the terminal. The menu works with arrow keys, Enter and taps.
3. A small host module defines one contract for all games. A game starts with a drawing surface, input and optional sound, and returns pause, resume and destroy functions.
4. Each game is a separate module, loaded the first time someone selects it. A failed load shows `ErrorNotice` in the terminal with a retry.
5. Esc quits to the idle loop and returns focus to the cursor button. Tab leaves the terminal at any time.
6. Games pause when the tab is hidden, the terminal scrolls out of view or the window loses focus.
7. The touch pad appears under the terminal only while a game runs, with targets at least 44 px square. Page scrolling is locked only inside the terminal during play.
8. High scores are stored in the browser, and every read and write is guarded.

### Step B: Snake

- The snake is a call stack. Each pickup pushes a frame, and a crash ends the run as a stack overflow.
- 8 to 10 steps a second. Arrow keys or WASD, and swipes on touch.
- The mascot winces at game over and grins at a new high score.

### Step C: maze chase

- An original maze, written as a text file at 28 by 16 so one design fits phone and desktop.
- The player is a cursor glyph. Three or four chasers are bugs, each with a simple behaviour of its own.
- A coffee pickup lets the player squash bugs for a few seconds.
- Design the maze, glyphs, behaviours and title from scratch. Do not reproduce the layout, characters, names or sounds of any existing game.

### Step D: rock shooter

- A ship glyph with eight headings, thrust and inertia. Shots, rocks that split twice, and edges that wrap.
- 15 steps a second. Left and right turn, up thrusts and Space fires. Touch buttons do the same.
- The theme is clearing memory leaks from a heap.

### Step E: the bug hunt

- Seven bug buttons, placed from a data file and drawn in the dim colour. Each wiggles slightly on hover and focus.
- Catching one flashes the bug red, makes the mascot look surprised, and reveals the counter in red in the status line.
- Catching all seven adds a link to the bonus page in the footer.
- One of the seven is the old Monkeytype link, with its original message, "Oh, You found me!".

### Step F: sound

- `audio.ts` loads only when someone finds and clicks the hidden sound control, or types its code into the command line. The starting idea is a dim note glyph in the footer that turns red, with red also marking a playing divider and the equaliser's peak.
- Three synthesised voices: a pluck, a blip and a noise burst. No audio files.
- A small player reads a tab-style divider's text and plays it. Riffs are original or public domain, and wobbblefoot approves each one.
- The interests equaliser follows the real signal while something plays.
- Games use the same voices when sound is on.

### Step G: the bonus page and mascot reactions

- `/secret/` has a keyboard synth on the home row and a list of what the visitor found. It carries `noindex` and is left out of the sitemap.
- Wire the remaining mascot reactions: a blink on a timer, a grin on hover, sleep after a minute idle, and an occasional glance toward a nearby secret.
- Add a greeting in an HTML comment at the top of the home page source.

### Step H: the hidden command line

- The game area accepts typed commands once a visitor finds out. ui decides how it reveals itself, and nothing on the page says it exists.
- It is a real text input with an accessible name. Enter runs a command, Esc leaves, and Tab is never trapped.
- Commands come from a fixed list in a data file: the games, sound, the bonus page, clue codes and a few harmless replies. Unknown input gets a short in-character reply.
- Input is never evaluated, never inserted as HTML and never sent anywhere.
- The parser ships inside the arcade shell module, so visitors who never open the arcade download nothing extra.

### Step I: the delayed visitor line

- Once per visit, after about a minute or when the visitor returns to the tab, the status line shows one short line. It is built from at most two facts: local time and time-zone city, battery level, processor cores or device type.
- Read in the browser only. No graphics-card name, canvas or font probing. Nothing is sent, and only a "shown" flag is stored.
- The templates live in `src/data/site.ts`, and wobbblefoot approves each one. A missing fact is skipped, never guessed.
- The colophon's privacy section says in one plain line that these details are read on the visitor's device and never leave it. Next to it, a "forget me" button clears everything the site stores.
- It is text, so it still appears under reduced motion. It sits in a polite live region and is announced once.

### Step J: the mystery trail

- Built last, because it ties the other eggs together. It can be cut without touching them.
- Clues hide in source comments, page titles, drawings, status lines and the bug hunt. Each leads to a code for the command line, and following them all ends at the bonus page.
- At least one complete route works by keyboard and screen reader alone. No clue relies on colour or a mouse.
- Progress is stored in the browser only, and "forget me" clears it.
- wobbblefoot writes or approves every clue.

**Do not** add any visible label, tooltip, banner, badge or onboarding for games, sound, bugs, the command line or the trail. Do not add a leaderboard, network calls or stored personal data. Do not use the names, characters or mazes of existing games.

**Acceptance, for each game**

- [ ] Playable from start to game over by keyboard alone and by touch alone.
- [ ] Esc exits and focus returns to the cursor button. Tab is never trapped.
- [ ] The game pauses when the tab is hidden and resumes cleanly.
- [ ] Its module is 4 KB compressed or less, and the browser does not request it until the game is selected.
- [ ] No console errors and no policy violations.

**Acceptance, for the phase**

- [ ] A text search of every rendered page finds no visible mention of games, the arcade, sound, bugs to catch, the command line or the trail. The exceptions are the colophon's general line that the site has secrets, and its privacy line about the visitor line.
- [ ] Script loaded up front is still within 15 KB.
- [ ] With JavaScript off, the terminal shows its static frame and nothing is broken.
- [ ] With reduced motion on, the idle loop is still and a chosen game still runs.
- [ ] Typing markup or a script tag into the command line shows it as plain text and runs nothing.
- [ ] The visitor line makes no network request, and "forget me" clears every stored value.

**Stop and ask.** After Step A, after each game, before any game title is final, after Step F for each riff, for the command list in Step H, for the templates in Step I, and for every clue in Step J.

## Phase 10: Responsive refinement

**Goal.** Every page, drawing and control works from 320 px to a wide monitor, checked on real devices.

**Tasks**

1. Run the overflow suite on every route at 320, 360, 390, 768, 1024, 1280 and 1920 px. Fix the cause of each failure.
2. Confirm that every drawing wider than 36 columns has a narrow version, and that zooming to 200% and 400% switches to it.
3. Measure every interactive element. Nav links, switches and the game pad are at least 44 px, and nothing is under 24 px.
4. Check the terminal and each game at phone size, in portrait and landscape.
5. Check the intro at phone size and in a very large window. Cap the water layer's character count so large screens stay smooth.
6. Test on one real iPhone and one real Android phone: text size, tap targets, scrolling during a game, and use without a pointer.
7. Test Firefox and Safari on desktop for font rendering and page transitions.

**Acceptance**

- [ ] The overflow suite passes on every route.
- [ ] wobbblefoot has used the site on two real phones and listed any problems.
- [ ] No text is smaller than 11 px for art or 16 px for prose.

**Stop and ask.** Share the device findings before fixing anything that changes the design.

## Phase 11: Accessibility and performance testing

**Goal.** Show that the site meets each target, or record where and why it misses.

**Opening instruction.** "Run the site-quality-audit skill. Report only. Fix nothing until the report has been read."

**Tasks**

1. Run the full audit skill and produce its report.
2. Add the Chrome DevTools server for this phase. Record a performance trace of the home page with the idle loop running, and one during each game. Look for long tasks and layout work in each frame.
3. Walk through every page by keyboard, including opening, playing and leaving a game.
4. Do a screen reader pass with whichever reader is available. Check landmarks, headings, link names, drawing labels, the motion button and error messages.
5. Check with reduced motion on, with forced colours on, and at 200% text size.
6. Test on a slow network with the cache disabled, and watch the font swap and the intro.
7. Fix what fails. For anything left, write an entry in `docs/DECISIONS.md` with the reason.

**Do not** remove features wobbblefoot asked for in order to raise a score. Report the trade-off and ask.

**Acceptance**

- [ ] Every row of the performance table in BLUEPRINT.md is met or has a written exception.
- [ ] Zero axe violations, and the manual checklist is complete.
- [ ] No frame of any animation or game shows a task over 50 ms under 4× slowdown.

**Stop and ask.** Before any change that alters the intro, the games or the art to gain performance.

## Phase 12: Launch and cut-over

**Goal.** V2 becomes the public site, and the old address does what wobbblefoot decided. The site has been live since Phase 2, so the cut-over removes the "under construction" line and `noindex`, then runs the final checks.

**Tasks**

1. Remove development-only pages from the build, and confirm with a search of `dist/`.
2. Delete the sample draft, or confirm it is excluded.
3. Remove the "under construction" line and the site-wide `noindex`. Keep `noindex` on the 404 and bonus pages.
4. Run the audit one last time on the exact commit to be released.
5. After QA PASS and wobbblefoot's approval, master merges and pushes to `main`. Watch the workflow and confirm both jobs pass.
6. Run the live checklist from the deployment section of BLUEPRINT.md.
7. wobbblefoot applies the old-address decision by hand, in the V1 repository:
   - **Redirect.** Replace `index.html` with the redirect page from the appendix.
   - **Museum.** Remove the unofficial streaming link, then link to V1 from the colophon.
   - **Retire.** Unpublish Pages and archive the repository.
8. Tag the release `v2.0.0`.

**Do not** let any agent change the V1 repository, a GitHub setting or account security. wobbblefoot does those steps.

**Acceptance**

- [ ] Every item of the live checklist is ticked.
- [ ] The old address behaves as chosen.
- [ ] The release tag exists.

**Stop and ask.** Before the push in step 5.

## Phase 13: Final QA and documentation

**Goal.** wobbblefoot can maintain and publish the site without this plan or an AI.

**Tasks**

1. `README.md` covers what the site is, how to run it, how to publish a post in five steps, how to add a project, how to add or convert art, how to update dependencies safely, and how to roll back.
2. The colophon gets its final credits, licences, the accessibility statement and the page-weight figure.
3. Update `CLAUDE.md` and the skills with anything learned. Delete instructions that turned out wrong.
4. Record final measurements and all decisions in `docs/DECISIONS.md`.
5. wobbblefoot publishes one real post using only the README, as the test of the whole system.
6. Set a reminder to review dependencies and account security every three months.

**Acceptance**

- [ ] wobbblefoot publishes a post from a Markdown file with no help.
- [ ] A fresh clone builds and passes tests by following the README alone.
- [ ] `CLAUDE.md` is still under about 80 lines.

**Stop and ask.** None. This is the handover.

## Appendix: reference material for the agents

These are sketches to adapt, not final files. Confirm every option name against current documentation.

### Content inventory: `src/data/site.ts`

These strings come from the V1 site. The tech-stack list is left out, as wobbblefoot asked.

```ts
export const site = {
  name: 'WobbbleFoot',
  url: 'https://wobbblefoot.github.io',
  brand: 'wobbblefoot@internet:~$',
  greeting: 'Hey There',
  taglines: [
    'Turning Coffee into Bugs since 2020.',
    'Currently in College, Permanently in a Call Stack.',
  ],
  quote: {
    text: 'I chose to program not because it was easy, but because I thought it was easy.',
    by: 'Me',
  },
  interests: ['Music & Games', 'Manga & Anime', 'Squashing Bugs'],
  contactLine: "Quick response not guaranteed, I don't use them often...",
  links: [
    { label: 'GitHub', href: 'https://github.com/WobbbleFoot' },
    { label: 'LinkedIn', href: 'https://www.linkedin.com/in/da-vid-wobbblefoot/' },
    { label: 'Stack Overflow', href: 'https://stackoverflow.com/users/28048911/wobbblefoot' },
    { label: 'X', href: 'https://x.com/WobbbleFoot' },
    { label: 'Instagram', href: 'https://www.instagram.com/wobbblefoot/' },
  ],
  hiddenLink: {
    label: 'Monkeytype',
    href: 'https://monkeytype.com/profile/WobbbleFoot',
    message: 'Oh, You found me!',
  },
  nav: [
    { label: 'home', href: '/' },
    { label: 'blog', href: '/blog/' },
    { label: 'projects', href: '/projects/' }, // shown once an entry exists
    { label: 'about', href: '/#about' },
  ],
  // Tone examples from wobbblefoot's brief. wobbblefoot approves each one.
  statusMessages: [
    'Coffee levels: CRITICALLY LOW.',
    'Everything is working. Probably.',
    'Currently compiling questionable life decisions.',
    'Last seen fighting a segmentation fault.',
  ],
  // Delayed visitor line. Placeholders; wobbblefoot approves each one.
  visitorLines: [
    "it's {time} in {city}. you should be asleep.",
    '{battery}% battery. stay a little longer.',
  ],
  notFound: '404: Productivity not found.',
} as const;
```

Still needed from wobbblefoot: the about text, which social links stay, and whether "An Unemployed Programmer" stays. That line appears only inside V1's unused hero image, so the sketch above leaves it out. One correction is already applied. V1 spells the contact line with "guarenteed", and the sketch uses "guaranteed".

### Deploy workflow

The structure follows Astro's guide. Replace each placeholder with the real 40-character commit SHA. The guide sets all three permissions at the top, so confirm that the workflow still works with two of them moved to the deploy job.

```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read

concurrency:
  group: pages
  cancel-in-progress: false

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@FULL_COMMIT_SHA # v7
        with:
          persist-credentials: false
      - name: Install, build and upload
        uses: withastro/action@FULL_COMMIT_SHA # v6
        with:
          node-version: 24

  deploy:
    needs: build
    runs-on: ubuntu-latest
    permissions:
      pages: write
      id-token: write
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    steps:
      - name: Deploy
        id: deployment
        uses: actions/deploy-pages@FULL_COMMIT_SHA # v5
```

Run the ASCII lint and Playwright tests in a separate `checks` job, and make the build job depend on it. A failing test then blocks the deploy.

### Small config files

```yaml
# pnpm-workspace.yaml
minimumReleaseAge: 4320   # minutes, which is three days
trustPolicy: no-downgrade
# allowBuilds lists the only packages whose install scripts may run.
# Confirm the current key name and shape in pnpm's documentation.
```

```ini
# .editorconfig
root = true

[*]
charset = utf-8
end_of_line = lf
indent_style = space
indent_size = 2
insert_final_newline = true
trim_trailing_whitespace = true

[src/ascii/**]
trim_trailing_whitespace = false
```

```text
# .gitattributes
* text=auto eol=lf
*.woff2 binary
*.png binary

# .prettierignore
src/ascii/
dist/
pnpm-lock.yaml
```

### Redirect page for the old repository

Use this only if wobbblefoot chooses the redirect. wobbblefoot puts it in place of `index.html` in `personal-website-v1` by hand.

```html
<!doctype html>
<html lang="en">
<meta charset="utf-8">
<title>WobbbleFoot has moved</title>
<link rel="canonical" href="https://wobbblefoot.github.io/">
<meta http-equiv="refresh" content="0; url=https://wobbblefoot.github.io/">
<p>This site has moved to
  <a href="https://wobbblefoot.github.io/">wobbblefoot.github.io</a>.</p>
</html>
```

### Character allow-list for drawings

Measured from Departure Mono 1.500.

| Group | Range or characters | Status |
| --- | --- | --- |
| Printable ASCII | U+0020 to U+007E | Always allowed |
| Box drawing | U+2500 to U+257F, all 128 | Allowed |
| Block elements | U+2580 to U+259F, all 32 | Allowed |
| Arrows | ← ↑ → ↓ | Allowed |
| Symbols | ♪ ♫ ★ ✦ ♥ · … | Allowed |
| Missing from the font | ▶ ● ◐, braille patterns, ☕ | Banned |
| Width not guaranteed | Emoji, Chinese, Japanese and Korean text | Banned in drawings, fine in prose |

### Test list

| Spec | Asserts |
| --- | --- |
| `ascii-lint` | Line lengths, allowed characters, column limits, frame sizes |
| `smoke` | Every route responds; an unknown route shows the custom 404; an article loads directly |
| `overflow` | No horizontal scroll on any route at seven widths |
| `a11y` | Zero axe violations per page type; every drawing labelled or hidden |
| `policy` | Zero policy violations, zero console errors, every request same-origin |
| `motion` | Reduced motion and the motion switch both stop all animation |
| `intro` | Once per session; 1.2 s at most; removed by any input; absent with reduced motion |
| `content` | Drafts absent from the build; empty states appear; the projects link follows the collection |
| `arcade` | Opens from the cursor; Esc returns focus; modules load on demand; nothing advertises it |
| `budgets` | Script, CSS, font and page-weight limits from the build output |
| `command` | Unknown input gets a reply; typed markup shows as plain text; Esc leaves; the parser loads only with the arcade |
| `visitor-line` | Once per visit; no network request; missing facts skipped; "forget me" clears storage |
| `links` | Every button image is local; no third-party request on `/links/` |

### Words that need wobbblefoot

No agent writes these. Each is a short task for wobbblefoot:

- [ ] The about text.
- [ ] Approval of each status message.
- [ ] The contact line, if it changes.
- [ ] Titles for the three games and the blog.
- [ ] The colophon's personal notes.
- [ ] At least one real post, if the blog should open with something.
- [ ] The visitor-line templates.
- [ ] Every clue in the mystery trail.
- [ ] The text on the 88x31 button, which friends' buttons to show, the webring to join, and the guestbook Discussion.
