#!/usr/bin/env bash
# .claude/hooks/gate.sh  (master only). Usage: gate.sh phase N | open AGENT | status
set -eu
dir="$(git rev-parse --path-format=absolute --git-common-dir)/wf-gate"
mkdir -p "$dir"
case "${1:-status}" in
  phase)  echo "$2" > "$dir/phase"; rm -f "$dir"/*.open ;;
  open)   cp "$dir/phase" "$dir/$2.open" ;;
  status) echo "phase $(cat "$dir/phase" 2>/dev/null)"; ls "$dir" ;;
  *) echo "usage: gate.sh phase N | open AGENT | status" >&2; exit 1 ;;
esac
