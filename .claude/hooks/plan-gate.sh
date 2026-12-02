#!/usr/bin/env bash
# .claude/hooks/plan-gate.sh  (PreToolUse on Edit, Write, NotebookEdit, Bash).
# A locked agent writes only in docs/agents/<agent>/. researcher and chat are
# always locked. Exit 2 refuses the call and shows stderr to the agent.
set -u
input=$(cat)
agent="${WF_AGENT:-unknown}"
# ~/code is a symlink, so compare real paths.
root=$(realpath -m "$CLAUDE_PROJECT_DIR")
tool=$(jq -r '.tool_name' <<<"$input")
gate="$(git -C "$root" rev-parse --path-format=absolute --git-common-dir)/wf-gate"
phase=$(cat "$gate/phase" 2>/dev/null || echo 0)
open=false
[ "$(cat "$gate/$agent.open" 2>/dev/null)" = "$phase" ] && open=true
reader=false   # researcher and chat: read-only outside their own folder
case "$agent" in researcher|chat) reader=true; open=false ;; esac

deny() { echo "PLAN GATE: $1" >&2; exit 2; }

case "$tool" in
  Edit|Write|NotebookEdit)
    path=$(jq -r '.tool_input.file_path // .tool_input.notebook_path // empty' <<<"$input")
    case "$path" in /*) ;; *) path="$root/$path" ;; esac
    case "$path" in */.git/*|*/.git) deny "never edit inside .git" ;; esac
    path=$(realpath -m "$path")
    case "$path" in
      */.git/*|*/.git) deny "never edit inside .git" ;;
      "$root/docs/agents/$agent/"*) exit 0 ;;
    esac
    $reader && deny "$agent is read-only outside docs/agents/$agent/"
    $open || deny "phase $phase plan not approved. Write docs/agents/$agent/plan.md and send it to master." ;;
  Bash)
    cmd=$(jq -r '.tool_input.command' <<<"$input")
    if [ "$agent" != master ] && grep -Eq 'wf-gate|wf-msg|gate\.sh +(phase|open)' <<<"$cmd"; then
      deny "only master opens gates"
    fi
    if $reader && grep -Eq 'git +(reset|cherry-pick|revert)|--no-verify' <<<"$cmd"; then
      deny "$agent is read-only outside docs/agents/$agent/"
    fi
    if ! $open && grep -Eq 'git +(merge|rebase|push)|pnpm +(add|remove|up|update|install)' <<<"$cmd"; then
      $reader && deny "$agent never merges, pushes or changes packages"
      deny "phase $phase plan not approved yet"
    fi ;;
esac
exit 0
