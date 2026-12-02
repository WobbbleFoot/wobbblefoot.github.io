#!/usr/bin/env bash
# .claude/hooks/git-pre-commit.sh  Installed as the pre-commit hook in the git
# common dir, so every worktree uses it.
# On agent/researcher and agent/chat, every staged file must sit in that agent's folder.
branch=$(git branch --show-current)
case "$branch" in
  agent/researcher|agent/chat) a=${branch#agent/} ;;
  *) exit 0 ;;
esac
bad=$(git diff --cached --name-only | grep -v "^docs/agents/$a/" || true)
[ -z "$bad" ] && exit 0
echo "pre-commit: $branch may commit only docs/agents/$a/. Unstage: $bad" >&2
exit 1
