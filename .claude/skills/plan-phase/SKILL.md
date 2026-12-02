---
name: plan-phase
description: A manager's phase planning for ui, platform or qa. Run when master sends PHASE n OPEN. Grills master on the slice, writes docs/agents/<agent>/plan.md in chunks and sends PLAN READY.
effort: xhigh
---

# Plan your slice of a phase (ui, platform, qa)

Your agent name is in $WF_AGENT. Your folder is docs/agents/$WF_AGENT/.

1. Read your slice with `git show main:docs/agents/master/plan.md`, the
   phase in docs/BUILD_PLAN.md and its acceptance lists, and the Current
   state in your tech log.
2. Grill master on anything open in your slice with a GRILL message: the
   grilling skill's format, every question numbered with a recommended
   answer. Wait for the answers.
3. Write docs/agents/$WF_AGENT/plan.md from the template in
   docs/AGENT_TEAM.md, "Planning in chunks". Chunks run from one unit plus
   its check up to one whole feature. Each has Size, Builder, Files, Do and
   Done when. Chunks with words people read on the site go to your writer.
   qa plans tests in small chunks, written before or alongside the work
   they check.
4. Commit plan.md on your branch, send master PLAN READY, then wait.

The plan gate blocks every edit outside your folder until master approves.
Write by the unslop rules. Messages follow "Messages between agents" in
CLAUDE.md.
