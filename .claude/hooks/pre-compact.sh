#!/usr/bin/env bash
# .claude/hooks/pre-compact.sh  (PreCompact). Its stdout steers the summary.
input=$(cat)
a="${WF_AGENT:-unknown}"
sub=$(jq -r '.agent_id // empty' <<<"$input")
if [ -n "$sub" ]; then
  # A builder, writer, chore or helper.
  dir="$(git -C "$CLAUDE_PROJECT_DIR" rev-parse --path-format=absolute --git-common-dir)/wf-ctx/sub"
  mkdir -p "$dir"
  [ "$(jq -r '.trigger // empty' <<<"$input")" = auto ] && echo auto >> "$dir/$sub"
  if [ "$(cat "$dir/$sub" 2>/dev/null | wc -l)" -ge 3 ]; then
    echo "Start the summary with these words: ROTATE NOW. This is the third compaction, so a fresh agent takes over. Commit the finished steps, write the steps done and the next step under the chunk's sub-plan in plan.md (a helper puts them in its report), report 'ROTATE <chunk ID> from step <n>' to whoever spawned you, and stop."
  else
    echo "Keep: the chunk ID, the sub-plan step in progress, the files and checks left, and what your parent asked for."
  fi
  exit 0
fi
log="$CLAUDE_PROJECT_DIR/docs/agents/$a/tech-log.md"
[ -f "$log" ] && echo "- $(date '+%F %H:%M')  AUTO SNAPSHOT before compaction: branch $(git -C "$CLAUDE_PROJECT_DIR" branch --show-current), HEAD $(git -C "$CLAUDE_PROJECT_DIR" rev-parse --short HEAD), $(git -C "$CLAUDE_PROJECT_DIR" status --porcelain | wc -l) uncommitted files" >> "$log"
echo "Keep: you are the $a agent; the phase and chunk IDs in progress; which plans are approved; messages you are waiting on. Full state is in docs/agents/$a/tech-log.md."
