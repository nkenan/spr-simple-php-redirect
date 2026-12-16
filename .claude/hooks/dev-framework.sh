#!/usr/bin/env bash
# Fallback loader: keeps a local framework checkout on its stable branch.
# Does nothing unless DEV_FRAMEWORK_DIR points to a checkout. Never fails the session.
fw="${DEV_FRAMEWORK_DIR:-}"
[ -n "$fw" ] && [ -d "$fw" ] || exit 0

git -C "$fw" fetch -q origin stable >/dev/null 2>&1 || true
git -C "$fw" checkout -q stable >/dev/null 2>&1 || true
git -C "$fw" merge -q --ff-only origin/stable >/dev/null 2>&1 || true

want="$(tr -d '[:space:]' < "$fw/rules/VERSION" 2>/dev/null || true)"
proj="${CLAUDE_PROJECT_DIR:-$PWD}"
have="$(sed -n 's/.*:rules:start v=\([^ ]*\) .*/\1/p' "$proj/CLAUDE.md" 2>/dev/null | head -1 || true)"
if [ -n "$want" ] && [ -n "$have" ] && [ "$want" != "$have" ]; then
  echo "dev framework: rules block is v$have, framework has v$want (run the sync-rules skill)"
fi
exit 0
