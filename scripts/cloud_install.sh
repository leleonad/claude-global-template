#!/usr/bin/env bash
# Installs the Projects-optimized part of this repo into ~/.claude in a cloud container (Claude Projects
# threads, claude.ai/code). Called by the cloud environment's setup script (scripts/cloud_setup.sh, README).
# Local-only pieces (multi-session, handover, session_brief) are not installed.
# Never fails the setup: every step is best-effort, and existing files are left alone.
g=$(cd "$(dirname "$0")/.." && pwd); c=$HOME/.claude
CLOUD_SKILLS="git-workflow token-discipline vault promote-lesson new-project"
CLOUD_AGENTS="log-reader scout"
mkdir -p "$c/skills" "$c/agents" || exit 0
# The harness keeps its own skills in ~/.claude/skills, so link each skill instead of replacing the folder.
for n in $CLOUD_SKILLS; do [ -e "$c/skills/$n" ] || ln -s "$g/skills/$n" "$c/skills/$n"; done
for n in $CLOUD_AGENTS; do [ -e "$c/agents/$n.md" ] || ln -s "$g/agents/$n.md" "$c/agents/$n.md"; done
# Global rules for the cloud: profile + shared core + Projects rules (not CLAUDE.md, which adds local rules).
[ -e "$c/CLAUDE.md" ] || printf '@%s/profile.md\n@%s/core.md\n@%s/projects.md\n' "$g" "$g" "$g" > "$c/CLAUDE.md"
echo "claude-global installed from $g ($(git -C "$g" log -1 --format='%h %cs' 2>/dev/null))"
exit 0
