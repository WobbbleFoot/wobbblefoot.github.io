#!/usr/bin/env bash
# .claude/hooks/msg-gate.sh  (PreToolUse on SendMessage). The recipient is
# tool_input.to, a name with an optional " [ref]" after it.
set -u
input=$(cat)
from="${WF_AGENT:-unknown}"
to=$(jq -r '.tool_input.to // empty' <<<"$input" | awk '{print tolower($1)}')
dir="$(git -C "$CLAUDE_PROJECT_DIR" rev-parse --path-format=absolute --git-common-dir)/wf-msg"
mkdir -p "$dir"
deny() { echo "MESSAGE GATE: $1" >&2; exit 2; }
[ -n "$to" ] || deny "name one recipient"
case "$to" in */*|.*) deny "bad recipient name" ;; esac

may_start() {  # from to
  case "$1:$2" in
    chat:*)            return 0 ;;  # chat may start with anyone
    *:chat)            return 1 ;;  # nobody else starts with chat
    master:*)          return 0 ;;
    researcher:master) return 0 ;;
    researcher:*)      return 1 ;;  # researcher starts only with master
    *:researcher)      return 1 ;;  # only master and chat start with researcher
    *)                 return 0 ;;  # ui, platform and qa as before
  esac
}
replying=false
[ -n "$(find "$dir/$to.to.$from" -mmin -1440 2>/dev/null)" ] && replying=true
if may_start "$from" "$to" || $replying; then
  touch "$dir/$from.to.$to"
  exit 0
fi
deny "$from can't start a conversation with $to. See 'The message gate' in docs/AGENT_TEAM.md."
