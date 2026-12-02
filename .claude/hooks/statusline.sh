#!/usr/bin/env bash
# .claude/hooks/statusline.sh  (statusLine). Shows the agent and its context use,
# and records both in .git/wf-ctx/<agent> for rotate-check.sh.
input=$(cat)
a="${WF_AGENT:-unknown}"
sid=$(jq -r '.session_id // empty' <<<"$input")
pct=$(jq -r '(.context_window.used_percentage // 0) | floor' <<<"$input")
proj=$(jq -r '.workspace.project_dir // .cwd' <<<"$input")
dir="$(git -C "$proj" rev-parse --path-format=absolute --git-common-dir 2>/dev/null)/wf-ctx"
case "$a" in
  master|ui|platform|qa|researcher|chat) [ -n "$sid" ] && mkdir -p "$dir" && echo "$sid $pct" > "$dir/$a" ;;
esac
echo "$a  ctx ${pct}%"
