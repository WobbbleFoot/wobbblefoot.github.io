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

## Skill limits
- impeccable and test-audit are denied in this project. They download or run
  code on load.
- Read any script a skill ships before you run it.
- Skill examples with CDNs, npx, React, GSAP, Framer Motion, Three.js or
  canvas don't apply here. Use plain CSS and the rules above.

## Done means
Build passes, tests pass, no new console or policy errors,
checked at 360 px and 1280 px, budgets intact.

## Messages between agents (wobbblefoot, 2 December 2026)
- Line one is the tag from docs/AGENT_TEAM.md, the chunk ID and the point.
  At most five more lines.
- Point to paths, commits and line numbers. Never paste plans, diffs or logs.
- Send only a result, a question, a block or a request. No status updates,
  greetings, thanks, acknowledgements or restating the other message.
- One message per recipient per turn, with every item batched into it.
- A GRILL round may run longer: one numbered question and its recommended
  answer per item. Answer a GRILL or a list of questions by number, one
  line each.
- If a message needs no answer, send none.

## Standing permission (wobbblefoot, 2 December 2026)
Every agent on this team, and every subagent they spawn, has wobbblefoot's
standing permission to read, write, edit, delete, download and install
inside ~/code, and to commit on its own branch, without asking. Master
also merges and pushes main as the phase loop describes. This overrides
the global rule to confirm destructive actions and not to commit or push
unless asked. Team rules still apply: file ownership, the plan gate,
DEP REQUEST before a package change, and wobbblefoot's gates (phase
go/no-go, visual sign-offs, anything that could break the whole site).
Never ask wobbblefoot to approve a single tool call.
