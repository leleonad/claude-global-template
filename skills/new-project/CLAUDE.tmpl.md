# CLAUDE.md

Project rules. Global rules: `~/.claude/CLAUDE.md`. Keep this file at or under 600 tokens and accurate.

## Snapshot
- **What:** <one sentence>
- **Stack:** <framework, language/version, DB, hosting>
- **Package manager:** <pnpm | npm | ...>; never mix lockfiles. **Monorepo:** <no | packages + their CLAUDE.md>
- **Spec:** <docs/PRD.md or vault brief path>; read before feature-level plans.
- **Vault:** `<vault>/Projects/<Name>/` (vault path in `profile.md`; delete this line if none)

## Safety (project-specific)
- <live systems/DBs not to touch, secrets files (never print), deploy rule: The user deploys>

## Commands
<install / dev / build / typecheck / lint / test single / test full>, or "skill `ops`" once long.
Never guess flags; add a command here after confirming it works.

## Architecture
<5-10 line folder map, or "skill `<name>-map`">

## Conventions
- <style, naming, error handling>. Done = <typecheck + lint + relevant tests pass; build if config changed>.
- Git: skill `git-workflow`<; branch prefix ...>. <Multi-session: skill `multi-session` + docs/ROADMAP.md>

## Skills (`.claude/skills/`, load before)
| Skill | Load before |
|---|---|
| <ops> | <building, testing, deploying> |
