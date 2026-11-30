#!/usr/bin/env bash
# Local install on macOS / Linux / WSL. Run from anywhere: bash ~/claude-global/scripts/local_install.sh
# Links skills, agents and scripts into ~/.claude and writes a one-line ~/.claude/CLAUDE.md stub.
# Refuses to touch anything that already exists; move it aside (or into this repo) first.
set -e
g=$(cd "$(dirname "$0")/.." && pwd); c=$HOME/.claude
mkdir -p "$c"
for d in skills agents scripts; do
  if [ -e "$c/$d" ] && [ ! -L "$c/$d" ]; then echo "skip $c/$d: exists (move its content into $g/$d, then rerun)"
  else ln -sfn "$g/$d" "$c/$d"; echo "linked $c/$d"; fi
done
if [ -e "$c/CLAUDE.md" ]; then echo "skip $c/CLAUDE.md: exists (add the line @$g/CLAUDE.md to it yourself)"
else echo "@$g/CLAUDE.md" > "$c/CLAUDE.md"; echo "wrote $c/CLAUDE.md"; fi
grep -q '<your name>' "$g/profile.md" && echo "next: fill in $g/profile.md"
exit 0
