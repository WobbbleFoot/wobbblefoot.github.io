# Decisions

Newest at the bottom. Each entry says what was decided, who decided it and why.

## 2026-12-02, Phase 0 and Phase 1

### Phase 1 results
- V1's default branch head was e03fadaa7042b6828c3e2aaa283f1b4629c88251, which matches the audit. The tag `v1-final` points at it. Nothing else in personal-website-v1 changed.
- The zipball of `v1-final` is saved outside the repository, in ~/Projects/personal-website-v2/archive/v1-final.zip.
- WobbbleFoot/wobbblefoot.github.io exists and is public. main is the default branch from the first push.
- Dependabot alerts, secret scanning and push protection are on. Dependabot security updates stay off. Phase 2 adds dependabot.yml.
- Ruleset `protect-main` (id 28584356) is active on refs/heads/main. It blocks deletion and non-fast-forward pushes and has no bypass actors. No test force push was made, because the setup rules forbid force-pushing. The ruleset was checked through the API instead.
- The Pages API accepted `build_type: workflow` on the empty repository, so the Pages source is GitHub Actions.
- The account security step is manual and left to wobbblefoot: a passkey or hardware-key second factor, and a review of authorised apps and personal access tokens.

### wobbblefoot's choices
- Old address: museum. V1 stays online and the colophon links to it. Before that, the unofficial streaming link comes out of V1 and the image-rights question gets an answer. Nothing happens until Phase 12, and wobbblefoot does it by hand.
- Code licence: GPL-3.0.
- Writing and art: CC BY-NC-SA 4.0.
- No licence file is written yet. Phase 2 or later adds LICENSE and the content statement.
- Usage credits are on and a monthly spend limit is set.

### Standing decisions carried into the repository
- BLUEPRINT's design sections are starting ideas for ui. Its "What is fixed and what is an idea" lists the rails that master and qa hold ui to.
- pnpm 12.23 or later, pinned through Corepack in package.json, with `trustPolicy: no-downgrade` in pnpm-workspace.yaml. pnpm is not installed globally. Corepack's shim is on PATH.

### Skills
- grilling is vendored word for word from github.com/mattpocock/skills, skills/productivity/grilling/SKILL.md, at commit fe3b143d813e0d9f0b22531e4e4c5f239745d643 (2026-11-30). LICENSE is the repository's MIT file. The upstream folder's agents/openai.yaml, a display manifest for another tool, is left out.
- ponytail has no LICENSE file in ~/.claude/skills. Its frontmatter says `license: MIT`. wobbblefoot chose to commit it anyway.
- unslop and humanizer are committed with their MIT LICENSE files.
- impeccable and test-audit are dropped and denied, by wobbblefoot's choice. impeccable downloads and runs a binary from GitHub on first use. test-audit runs gstack commands when it loads, including an update check against GitHub. ui now has 4 role skills and qa 6.
- The other role skills are local copies, gitignored, because most have no licence. The audit before copying found these cautions, now in CLAUDE.md under "Skill limits": webapp-testing tells the agent to run its scripts before reading them; ascii-animation, accessible-animation and micro-interaction show CDN, npx, GSAP, Framer and Three.js examples; autonomous-investigation is a market-research protocol. security-audit's full mode writes reports to ~/security-audit-skill/.
- Skill(...) deny rules take exact names. The docs define no wildcard for skills, so gsap-*, threejs-* and next-* are expanded to every installed name. taste-skill and react-view-transitions have different frontmatter names, design-taste-frontend and vercel-react-view-transitions, and both forms are denied.
- unslop sets `disable-model-invocation`, and the docs say such a skill can't be preloaded. No `skills:` line names it. Every builder, writer, chore and helper body tells it to read .claude/skills/unslop/SKILL.md first. The writers keep their fallback line.

### Settings and messaging
- ~/.claude/settings.json gained `permissions.defaultMode: "bypassPermissions"` and `skipDangerousModePermissionPrompt: true`, with wobbblefoot's yes. Nothing else changed.
- .claude/settings.json follows the sketch with these changes, approved by wobbblefoot:
  - No `crossSessionInbound`. A project file can only set a value stricter than `accept`. start-agent.sh passes `--settings '{"crossSessionInbound":"accept"}'` instead. Sessions that herdr restores lack the flag, but the default still delivers between two bypass sessions.
  - `GSTACK_SKILL_ROUTING=off` beside `GSTACK_DESTRUCTIVE_GUARD=off`. gstack's prompt router runs on every incoming message and suggests unrelated skills.
  - The deny list holds exact skill names, plus impeccable and test-audit.
- The dangerous-rm prompt in bypass mode is turned off only by the environment variable `CLAUDE_CODE_EVEN_MORE_DANGEROUSLY_SKIP_PERMISSIONS=1` at launch. A settings `env` block can't set it. With wobbblefoot's yes, launch-wf.sh sets it on each agent's tab.
- The messaging tool is SendMessage, and the recipient is `tool_input.to`. That comes from the tool's own schema. The docs don't say whether a PreToolUse matcher fires on it, so Phase 0 tests it.
- wobbblefoot asked that messages between agents stay short and to the point. CLAUDE.md has a "Messages between agents" section, and docs/AGENT_TEAM.md points to it.

### Changes to the sketches
- plan-gate.sh compares real paths, because ~/code is a symlink and a session may report either form.
- statusline.sh writes a record only for the six agent names and only when a session ID is present.
- pre-compact.sh appends a snapshot only when the tech log exists.
- gate.sh prints usage for an unknown command.
- msg-gate.sh refuses a recipient name with a slash or a leading dot.
- herdr 0.9.5: every command, flag and JSON field the launch, start and swap scripts use exists. The keys in "Getting around" match herdr's defaults, and ~/.config/herdr/config.toml changes no key. `resume_agents_on_restore` defaults to true, and herdr's Claude integration is installed.

### Other notes
- Sessions in the repository without WF_AGENT are treated as an agent named unknown and are locked outside docs/agents/unknown/. To work in the repository by hand with Claude Code, start it with WF_AGENT=master or edit outside Claude Code.
- The git author email in commits is the one V1 already used publicly. To hide it, set a GitHub noreply address in git config before the first push.
- plan-gate.sh also checks the raw path for .git before it resolves symlinks. Without that, .git/hooks/pre-commit, a symlink to the committed hook, slipped past the .git rule.
- pre-compact.sh runs its git commands with -C on the project directory. Before, the snapshot named whatever branch the shell stood in.

### Phase 0 test results
Hook tests, by piping fake tool calls (44 of 44 pass):
- Plan gate: ui's edit to src/x.txt is refused while locked, by symlink path and real path, and a `..` escape is refused. ui's edit to docs/agents/ui/plan.md works. After `gate.sh phase 2` and `gate.sh open ui`, ui's edit to src/x.txt and `git merge main` work, and platform stays locked. ui can't run `gate.sh open`. git push and pnpm add are refused while locked. Edits inside .git are refused for every agent, open or not.
- With every gate open, researcher and chat can edit only their own folders. researcher's git merge, rebase, push, reset, pnpm add and `commit --no-verify` are refused, and a plain commit is allowed. chat's git push is refused.
- Message gate: refuses researcher to ui, ui to researcher, and master, ui or researcher starting with chat. Allows researcher to master, master and chat to researcher, chat to master, ui, platform and qa, ui to platform and master, and ui's reply to chat after chat wrote first, including a recipient written as `chat [ref]`.
- Pre-commit hook: a commit on agent/researcher that stages a file outside its folder is refused. A commit of its own folder works.
- statusline.sh writes `<session> <pct>` to .git/wf-ctx/<agent>. rotate-check.sh at 81% blocks once with the handoff request, stays quiet on the next Stop, and starts swap.sh once handoff.md is newer than the request. researcher's request asks wobbblefoot first. Below 80% it does nothing.
- pre-compact.sh with an agent_id counts auto compactions and puts ROTATE NOW in the third summary.

Session tests with `claude -p`, Sonnet unless stated:
- wf-ui as ui in bypassPermissions: the Write to src/x.txt is refused by plan-gate.sh with no prompt. A chore subagent's Write to src/y.txt is refused the same way.
- The session-start text, including the unslop rules, is in a new session's context.
- taste-skill, design-taste-frontend, gsap-core, impeccable and next-dev-loop are blocked by the deny rules. frontend-design loads.
- wf-qa: grilling loads, and ponytail loads at level lite.
- msg-gate.sh fires on a real SendMessage call: qa to researcher is refused with the gate's message.
- ui-writer, one Fable 5.2 run: humanizer, ponytail and its six role skills are preloaded. unslop is not, as the docs say. The writer says it will read .claude/skills/unslop/SKILL.md first, as its fallback line tells it.
- Bypass mode runs with no prompt for a read in a sibling worktree, `rm -rf` of a folder the agent made, and curl. `rm -rf ~/...` is refused by the deny list, also with no prompt.
- The plan-phase skill loads with `effort: xhigh`. Whether the effort changes for the turn can't be seen from the CLI: the debug log shows the request's output_config collapsed. The docs say a skill's effort applies for the rest of the turn. If planning turns out to run at the session's level, the fallback in docs/AGENT_TEAM.md applies: managers run at their planning level, and master is switched by hand at phase start.

### Checks left for after launch
These need the live herdr session, or would disturb wobbblefoot's running herdr server, so Phase 0 didn't run them. Master checks them after the first start, with wobbblefoot:
- `/list-agents` in each tab shows the other five, and `echo $WF_AGENT` prints the tab's name.
- A session from start-agent.sh has its role file in context and no first message.
- A workspace trust dialog at first start in each worktree. launch-wf.sh reports it and carries on.
- swap.sh in a throwaway herdr session, and a message to `ui` reaching the fresh session after a swap.
- Whether herdr's own resume after a server restart keeps role, model, effort and WF_AGENT.
- `autoCompactWindow: 400000` taking effect in a subagent, and PreCompact carrying agent_id for a subagent. Neither is cheap to trigger in a test, and the docs don't say whether PreCompact fires for subagent compaction.
- gstack's guard staying silent with GSTACK_DESTRUCTIVE_GUARD=off. The hook's source reads that variable first.
