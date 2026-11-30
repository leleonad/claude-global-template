---
name: git-workflow
description: Default git conventions - branch names, commit size and messages, merging, what never to do (force-push, skipping hooks), remotes and pushing. Load before creating a branch, committing, merging, or pushing in any project (the project's CLAUDE.md overrides names).
---

# Git workflow (defaults; project rules win)

- Branches: `feat/...`, `fix/...` (or the project's prefix, e.g. milestone `m1/...`; streams `stream/<name>`).
- Commits: small, one logical change, imperative subject line; end with the attribution line the harness gives.
- Commit when the user asks or the project protocol says so; on the default branch, branch first.
- Before merging: build + relevant tests pass. Prefer `merge --ff-only` into integration.
- Never `push --force` shared branches. Never skip hooks or signing. Never commit secrets, `.env` or config imports.
- New commit over amend. Destructive ops (`reset --hard`, `checkout --`) only when nothing safer works; say so.
- Don't create remotes or push unless asked. If `gh` is missing, give the user the exact steps instead.
- Commit before you stop: uncommitted work is invisible to other sessions.
