#!/usr/bin/env bash
# .claude/team/swap.sh  Replaces one agent with a fresh session in the same pane.
# rotate-check.sh starts it. wobbblefoot can also run it by hand from any pane
# inside herdr: swap.sh <agent>.
set -u
a="$1"
here="$(cd "$(dirname "$0")" && pwd)"
pane=$(herdr agent get "$a" 2>/dev/null | jq -r '[.. | objects | .pane_id? // empty][0]')
[ -n "$pane" ] && [ "$pane" != null ] || { echo "no live agent named $a" >&2; exit 1; }
herdr agent wait "$a" --timeout 600000 >/dev/null 2>&1 || true   # let the last turn settle
herdr agent send-keys "$a" ctrl+c ctrl+c >/dev/null               # quit Claude Code
for _ in $(seq 30); do herdr agent get "$a" >/dev/null 2>&1 || break; sleep 1; done
"$here/start-agent.sh" "$a" "$pane"
herdr notification show "$a was swapped for a fresh session" \
  --body "It waits for you. Type resume in its tab, or the next message from another agent starts it." \
  --sound request >/dev/null 2>&1 || true
