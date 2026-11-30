---
name: new-project
description: Bootstrap a new project folder - small CLAUDE.md from a template, vault project folder, AGENTS.md for fallback agents, optional session-start hook, git init. Load when the user starts, creates or sets up a new project (e.g. "/new-project <Name> <description>") or runs setup in an empty or stub folder.
---

# New project

Input: `<Name> <one-line description>` (Name = folder name, also the vault folder name).

1. Ask at most 3 questions in one message: stack (+ hosting/DB), package manager, and where it runs:
   **Projects** (Claude Projects threads, the default) or **local** (sessions on your machines, multi-session yes/no).
2. **Show the plan** (files to write, scaffold commands) and wait for the user's yes before writing anything.
3. `CLAUDE.md` from `CLAUDE.tmpl.md` (this folder). Fill every `<...>`; delete lines that don't apply.
   Stay at or under 600 tokens; behaviour rules are global, don't copy them. Long detail (commands, file maps,
   gotchas) goes into `.claude/skills/<topic>/SKILL.md` with a "Load before ..." description, listed in the table.
   Project skill names must not collide with global ones (see `~/.claude/CLAUDE.md`).
4. Vault (local only, and only if `profile.md` names one; in Projects, project memory takes this role, so skip it):
   copy `<vault>/Projects/_template/` to `<vault>/Projects/<Name>/`; fill `Architecture.md` with what's
   known; leave `Gotchas.md` and `Decisions/` empty (delete the example).
5. `AGENTS.md`: the snippet in skill `handover`.
6. Local multi-session yes (never in Projects: the coordinator and threads replace it): `.claude/settings.json` SessionStart hook calling the global brief script:
   ```json
   {"hooks":{"SessionStart":[{"hooks":[{"type":"command","timeout":30,
     "command":"bash ~/.claude/scripts/session_brief.sh --repo . --integration main --tickets docs/ROADMAP.md --gotchas \"<vault>/Projects/<Name>/Gotchas.md\""}]}]}}
   ```
   plus `docs/ROADMAP.md` and `docs/streams/` per skill `multi-session`.
7. Scaffold the stack (production-ready from the first commit: env.example, no debug prints, input validation).
   Downloads/new tools only with the user's yes.
8. `git init`; first commit = scaffold + CLAUDE.md + AGENTS.md (skill `git-workflow`).
9. Report: files written, what the user should try first. Projects: add the new repo to the project's repositories. If the user's claude-global
   copy is private, add it too (README, Cloud setup); a public copy is cloned by the setup script. No copy of the rules is needed.
   Also set the project's instructions to the block in `~/claude-global/project-instructions.md` (last line from
   `profile.md`): the coordinator asks the user's OK and saves it, or the user pastes it into Project settings.

Existing project with an old long CLAUDE.md: migration is a separate, approved-per-project task; don't do it here.
