# How the team works

Master keeps this file current. The full design is docs/AGENT_TEAM.md.

## The agents

| Agent | Worktree | Branch | Job |
| --- | --- | --- | --- |
| master | ~/code/wobbblefoot.github.io | main | Phase plans, approvals, merges, pushes, disputes, the master log |
| ui | ~/code/wf-ui | agent/ui | The design, tokens, fonts, art, motion, intro, mascot, games, sound, discoveries |
| platform | ~/code/wf-platform | agent/platform | Astro, packages, pages, layouts, collections, feeds, base and prose styles, security policy, CI |
| qa | ~/code/wf-qa | agent/qa | Tests, ASCII lint, budgets, audits, branch reviews, dependency checks |
| researcher | ~/code/wf-researcher | agent/researcher | Research for wobbblefoot. Writes only in docs/agents/researcher/ |
| chat | ~/code/wf-chat | agent/chat | Talks with wobbblefoot. Writes only in docs/agents/chat/ |

qa reviews branches in ~/code/wf-review, a detached worktree.

## Who owns which files

An agent edits only its own files. To change another agent's file, send
its owner a REQUEST.

| Owner | Files |
| --- | --- |
| ui | src/styles/tokens.css and ascii.css; src/ascii/; the art, mascot, arcade, intro and error-art components; src/scripts/motion.ts, eggs.ts, audio.ts and games/; public/fonts/ and public/cursors/; scripts/ascii/ |
| platform | astro.config, package.json, pnpm files, tsconfig; src/content.config.ts and the content folder structure; src/pages/; src/layouts/; src/data/site.ts and links.ts; base.css and prose.css; .github/; everything else in public/ |
| qa | tests/; the Playwright config; budget config; the site-quality-audit skill and its checklist; docs/agents/qa/reports/ |
| researcher | docs/agents/researcher/ |
| chat | docs/agents/chat/ |
| master | docs/agents/master/; this file; docs/DECISIONS.md; CLAUDE.md; .claude/agents/, hooks/, skills/ and team/ |
| wobbblefoot only | .claude/settings.json; posts, projects, the about text and any personal fact |

Pages belong to platform and import ui's components.

## The phase loop

1. Open. Master runs `gate.sh phase N` and /plan-phase-master, grills
   wobbblefoot, writes master/plan.md, gets wobbblefoot's yes, opens its own
   gate and sends PHASE n OPEN.
2. Plan. Each manager runs /plan-phase, grills master, writes its plan.md
   and sends PLAN READY.
3. Approve. Master reviews the three plans together and runs
   `gate.sh open <agent>` for each approved plan.
4. Build. Managers hand one chunk at a time to a builder, or to a writer
   when the chunk has words people read on the site. Builders commit each
   step on the agent's branch.
5. Review and ship. A finished slice goes to qa as a REVIEW REQUEST. On QA
   PASS, master merges to main, pushes, which deploys, and sends MERGED.
   Managers then merge main into their branches.
6. Sign-off. ui sends SIGN-OFF with screenshots, and master takes them to
   wobbblefoot.
7. Close. qa audits main, every agent updates its log, master merges
   agent/researcher and agent/chat after checking they touch only their
   folders, and asks wobbblefoot for go or no-go.

## Gates

- Plan gate: every phase starts locked. A locked agent writes only in its
  own folder and can't merge, rebase, push or change packages. researcher
  and chat are always locked. State lives in .git/wf-gate/.
- Message gate: researcher starts conversations only with master. Only
  master and chat start one with researcher. Nobody but chat starts one
  with chat. Anyone may reply within 24 hours. Records live in .git/wf-msg/.
- Pre-commit hook: commits on agent/researcher and agent/chat may stage
  only that agent's folder.

## Messages

Tags and their meanings are in docs/AGENT_TEAM.md, "Messages". The format
is in CLAUDE.md, "Messages between agents".

## Logs and swaps

Each agent keeps docs/agents/<agent>/tech-log.md, and master keeps
master/master-log.md and approvals.md. Update the Current state after
every task. Past 80% context, the Stop hook asks for
docs/agents/<agent>/handoff.md, and swap.sh starts a fresh session in the
same tab. A fresh session reads its handoff first.
