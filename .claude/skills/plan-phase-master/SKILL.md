---
name: plan-phase-master
description: Master's phase planning. Run when wobbblefoot tells master to start a phase. Grills wobbblefoot, writes docs/agents/master/plan.md and opens the phase after approval.
effort: high
---

# Plan a phase (master)

The phase number is in the arguments or in wobbblefoot's message.

1. Run `.claude/hooks/gate.sh phase <n>` if this phase isn't set yet.
   Check with `.claude/hooks/gate.sh status`.
2. Read the phase in docs/BUILD_PLAN.md, the Current state in
   docs/agents/master/master-log.md, docs/DECISIONS.md and the managers'
   tech logs on their branches.
3. Run the grilling skill on wobbblefoot until nothing in this phase is a
   guess.
4. Write docs/agents/master/plan.md: the phase goal, each manager's slice,
   chunk-ID ranges, cross-dependencies and order, and the visual sign-offs.
   Put the phase's opening instruction from BUILD_PLAN.md into the slices.
5. Ask wobbblefoot to approve it, then wait.
6. Once wobbblefoot says yes, record it in docs/agents/master/approvals.md,
   run `.claude/hooks/gate.sh open master`, commit, and send each manager
   PHASE <n> OPEN with its slice.
7. Update the Current state and journal in the master log.

Write by the unslop rules. Messages follow "Messages between agents" in
CLAUDE.md.
