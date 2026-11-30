---
name: handover
description: Local sessions only. Handing work to fallback agents (Cline, opencode, Antigravity) or another session and taking it back - AGENTS.md pointing at the same SKILL.md files, HANDOVER.md contents, reviewing their commits. Load before writing or updating AGENTS.md or a HANDOVER file, when tokens are about to run out mid-task, or when resuming after a fallback agent worked.
---

# Handover

## AGENTS.md (one per project, repo root)
Fallback agents don't load skills, so AGENTS.md points them at the same files (no copies):

    # AGENTS.md
    Read CLAUDE.md first; its rules apply to you. Global rules: ~/.claude/CLAUDE.md.
    Before a task, read the matching skill file (table in CLAUDE.md):
      project: .claude/skills/<name>/SKILL.md    global: ~/.claude/skills/<name>/SKILL.md
    Add a commit trailer `Agent: <cline|opencode|antigravity>`.
    When you stop, write status to docs/HANDOVER.md.

Agent-specific setup notes (if any) live in the vault from `profile.md`, e.g. `<vault>/agent-kits/`.

## HANDOVER.md (local only; in Claude Projects the thread checklist and project memory replace it)
Current state only: task in progress, branch + last commit, verified vs not verified, next step, open
questions for the user. Replace stale content; history lives in git and CHANGELOG.

## Taking back over
Read HANDOVER, review commits since your last one that carry `Agent:` (`git log --grep "Agent:"`), and re-run
the relevant tests before building on them.
