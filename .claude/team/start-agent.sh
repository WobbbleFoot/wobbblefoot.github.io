#!/usr/bin/env bash
# .claude/team/start-agent.sh  Starts one agent in an empty herdr pane, with its
# role file in the system prompt and no first message. The launch script and
# swap.sh both use it. Usage: start-agent.sh <agent> <pane-id> [session-id]
# A session ID resumes that exact session instead of starting a fresh one.
# The pane's tab supplies WF_AGENT and the working directory. --add-dir lets the
# agent read the sibling worktrees under ~/code without a prompt.
# --settings makes inbound messages from the other agents arrive without an
# approval dialog. A project settings file can't set accept.
set -eu
a="$1"; pane="$2"; resume="${3:-}"; base="$HOME/code"
case "$a" in
  master)     dir=wobbblefoot.github.io model=opus  effort=medium ;;
  ui)         dir=wf-ui                 model=fable effort=high ;;
  platform)   dir=wf-platform           model=opus  effort=high ;;
  qa)         dir=wf-qa                 model=opus  effort=high ;;
  researcher) dir=wf-researcher         model=opus  effort=high ;;
  chat)       dir=wf-chat               model=opus  effort=medium ;;
  *) echo "unknown agent: $a" >&2; exit 1 ;;
esac
role="$base/$dir/.claude/team/roles/$a.md"
[ -f "$role" ] || { echo "missing role file: $role" >&2; exit 1; }
set -- --name "$a" --model "$model" --effort "$effort" --append-system-prompt-file "$role" \
  --permission-mode bypassPermissions --add-dir "$base" \
  --settings '{"crossSessionInbound":"accept"}'
[ -n "$resume" ] && set -- "$@" --resume "$resume"
herdr agent start "$a" --kind claude --pane "$pane" -- "$@"
