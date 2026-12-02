#!/usr/bin/env bash
# .claude/hooks/rotate-check.sh  (Stop). Past 80% context, asks the agent once
# for a handoff, then starts swap.sh after the handoff is written.
set -u
input=$(cat)
a="${WF_AGENT:-unknown}"
case "$a" in master|ui|platform|qa|researcher|chat) ;; *) exit 0 ;; esac
root="$CLAUDE_PROJECT_DIR"
sid=$(jq -r '.session_id' <<<"$input")
dir="$(git -C "$root" rev-parse --path-format=absolute --git-common-dir)/wf-ctx"
read -r rec_sid pct < "$dir/$a" 2>/dev/null || exit 0
[ "$rec_sid" = "$sid" ] && [ "${pct:-0}" -ge 80 ] || exit 0
asked="$dir/$a.asked"
handoff="$root/docs/agents/$a/handoff.md"

if [ "$(cat "$asked" 2>/dev/null)" != "$sid" ]; then
  echo "$sid" > "$asked"
  case "$a" in
    researcher|chat) why="Your context is ${pct}% full. Tell wobbblefoot and ask whether you can be swapped for a fresh session now. Only after wobbblefoot says yes, write $handoff: what you were working on, what is still open, and what wobbblefoot asked for. Then end your turn. If wobbblefoot says not yet, carry on." ;;
    master) why="Your context is ${pct}% full, so a fresh session will replace you. Finish only what you are doing now, update the Current state in your master log, and write $handoff: what is in flight, which messages you are waiting on, and what comes next. Then end your turn." ;;
    *) why="Your context is ${pct}% full, so a fresh session will replace you. Finish only the step you are on and commit it. Update the Current state in your tech log, write $handoff (chunk, step, what comes next, which messages you are waiting on), and send master ROTATING. Then end your turn." ;;
  esac
  jq -n --arg r "$why" '{decision: "block", reason: $r}'
  exit 0
fi

[ -f "$handoff" ] && [ "$handoff" -nt "$asked" ] || exit 0
setsid nohup "$root/.claude/team/swap.sh" "$a" </dev/null >/dev/null 2>&1 &
exit 0
