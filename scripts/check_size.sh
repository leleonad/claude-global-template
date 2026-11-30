#!/usr/bin/env bash
# Hard size cap for the rules (skill promote-lesson). Fails when the always-loaded files (re-read on every tool call)
# pass 6,000 bytes together, or any skill passes 5,000. Run from anywhere: bash scripts/check_size.sh
g=$(cd "$(dirname "$0")/.." && pwd); fail=0
total=$(cat "$g/profile.md" "$g/core.md" "$g/projects.md" | wc -c)
echo "always loaded (profile+core+projects): $total / 6000 bytes"
[ "$total" -gt 6000 ] && { echo "OVER CAP: merge or drop a line"; fail=1; }
for f in "$g"/skills/*/SKILL.md; do
  n=$(wc -c < "$f"); [ "$n" -gt 5000 ] && { echo "OVER CAP: ${f#$g/} $n / 5000 bytes"; fail=1; }
done
exit $fail
