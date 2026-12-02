#!/usr/bin/env bash
# .claude/hooks/session-start.sh  (SessionStart: startup, resume, compact, clear)
# unslop has disable-model-invocation set, so the hook prints it into context.
a="${WF_AGENT:-unknown}"
echo "You are the $a agent on wobbblefoot's V2 team. Before anything else, read the Current state in docs/agents/$a/tech-log.md, and in master's log with: git show main:docs/agents/master/master-log.md. Then run .claude/hooks/gate.sh status."
case "$a" in
  ui|platform|qa) echo "Load the ponytail skill at level lite now. Your role skills are listed in docs/AGENT_TEAM.md under Skills by agent." ;;
  researcher|chat) echo "Load the ponytail skill at level lite now. You are read-only outside docs/agents/$a/. Your role skills are listed in docs/AGENT_TEAM.md under Skills by agent." ;;
  master) echo "Your role skills are listed in docs/AGENT_TEAM.md under Skills by agent." ;;
esac
echo "Follow these writing rules in logs, plans, messages to wobbblefoot and other agents, commit messages and code comments. Words that people read on the site go to a writer builder."
cat "$CLAUDE_PROJECT_DIR/.claude/skills/unslop/SKILL.md"
