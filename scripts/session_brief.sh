#!/usr/bin/env bash
# Generic SessionStart brief (max 15 lines). Projects pass their specifics:
#   session_brief.sh [--repo DIR] [--integration BRANCH] [--tickets FILE] [--gotchas FILE]
# or env BRIEF_REPO / BRIEF_INTEGRATION / BRIEF_TICKETS / BRIEF_GOTCHAS. Missing parts are skipped silently.
repo=${BRIEF_REPO:-.}; integ=${BRIEF_INTEGRATION:-}; tickets=${BRIEF_TICKETS:-}; gotchas=${BRIEF_GOTCHAS:-}
while [ $# -gt 0 ]; do
  case $1 in
    --repo) repo=$2; shift 2;; --integration) integ=$2; shift 2;;
    --tickets) tickets=$2; shift 2;; --gotchas) gotchas=$2; shift 2;; *) shift;;
  esac
done
{
  if git -C "$repo" rev-parse --git-dir >/dev/null 2>&1; then
    br=$(git -C "$repo" branch --show-current)
    dirty=$(git -C "$repo" status --porcelain | wc -l | tr -d ' ')
    echo "branch: $br @ $(git -C "$repo" log -1 --format='%h %s' | cut -c1-70) | uncommitted files: $dirty"
    if [ -n "$integ" ] && [ "$br" != "$integ" ] && git -C "$repo" rev-parse -q --verify "$integ" >/dev/null; then
      echo "vs $integ: $(git -C "$repo" rev-list --count "$br..$integ") behind, $(git -C "$repo" rev-list --count "$integ..$br") ahead"
    fi
  fi
  if [ -f "$tickets" ]; then
    echo "open tickets ($tickets):"
    grep -E '^\s*[-*] \[ \]' "$tickets" | head -5 | cut -c1-100
  fi
  if [ -f "$gotchas" ]; then
    echo "latest gotchas:"
    { grep -E '^#{2,3} ' "$gotchas" || grep -E '^- ' "$gotchas"; } | tail -3 | cut -c1-100
  fi
} | head -15
