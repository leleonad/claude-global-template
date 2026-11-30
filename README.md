# claude-global (template)

A global rules layer for Claude Code: one repo that gives every session, on your machines and in
**Claude Projects** cloud threads, the same preferences, safety rules, skills and helper agents.

## What's inside
| Path | What it does | Local | Cloud (Projects) |
|---|---|---|---|
| `profile.md` | **Everything personal: fill this in.** Who you are, how you want answers, vault path | yes | yes |
| `core.md` | Shared rules: secrets, no surprise installs, verify before done, estimates vs facts | yes | yes |
| `CLAUDE.md` | Local entry point: `@profile.md` + `@core.md` + local rules | yes | no |
| `projects.md` | Rules for the Projects coordinator and threads (thread per feature, cache-read cost, routing, models) | no | yes |
| skills `git-workflow`, `token-discipline`, `vault`, `promote-lesson`, `new-project` | Load-on-demand procedures | yes | yes |
| skills `multi-session`, `handover`; `scripts/session_brief.sh` | Parallel local sessions, fallback agents, a start-of-session brief | yes | no |
| agents `scout`, `log-reader` | Cheap Haiku helpers for searches and long logs | yes | yes |
| `project-instructions.md` | Coordinator rules to paste into each Claude Project's instructions (the project chat doesn't load this repo) | no | yes |
| `.github/workflows/` | Daily template sync into your copy; size-cap check on PRs | GitHub | GitHub |

## 1. Make your copy
1. On GitHub: **Use this template > Create a new repository**, name it `claude-global`.
   - **Public** copy: cloud setup needs no per-project step. Only do this if `profile.md` holds nothing private.
   - **Private** copy: add it to each Claude Project's repositories (step 3).
2. Edit `profile.md` (replace every `<...>`). It is the only file you need to change; keeping your edits there
   makes pulling template updates painless.

## 2. Local install
macOS / Linux / WSL:
```bash
git clone https://github.com/<your-github-user>/claude-global.git ~/claude-global
bash ~/claude-global/scripts/local_install.sh
```
Windows (PowerShell):
```powershell
git clone https://github.com/<your-github-user>/claude-global.git $HOME\claude-global
$g="$HOME\claude-global"; $c="$HOME\.claude"; New-Item -ItemType Directory -Force $c | Out-Null
foreach($d in "skills","agents","scripts"){ New-Item -ItemType Junction -Path "$c\$d" -Target "$g\$d" }
Set-Content -Encoding ascii "$c\CLAUDE.md" "@~/claude-global/CLAUDE.md"
```
If `~/.claude/skills` etc. already exist as real folders, move their content into the repo first.
`~/.claude/CLAUDE.md` is a one-line import, so `git pull` updates your rules with no copy step.
Check: in a new session, `/memory` lists the user memory and `/agents` shows `scout` and `log-reader`.

Optional quiet auto-pull, merged into `~/.claude/settings.json` (keep your other hooks):
```json
{"hooks":{"SessionStart":[{"hooks":[{"type":"command","timeout":15,
  "command":"git -C ~/claude-global pull --ff-only -q >/dev/null 2>&1 || true"}]}]}}
```

## 3. Cloud setup (Claude Projects, claude.ai/code)
1. claude.ai/code > your cloud environment > **Setup script**: paste `scripts/cloud_setup.sh` and set `REPO`
   to your copy (`you/claude-global`).
2. Private copy only: add the repo to each Claude Project's repositories (Project settings). A setup script
   can't fetch a private repo, but it can copy the checkout the session already has.
3. Check: in a new thread, ask "which global skills do you have?". It should name the five cloud skills.

The script copies (or clones) the repo to `~/claude-global`, so a thread that edits the repo doesn't change its
own rules mid-session. `scripts/cloud_install.sh` then links the cloud skills and agents into `~/.claude` and
writes a stub `~/.claude/CLAUDE.md` importing `profile.md`, `core.md` and `projects.md`. Nothing found: nothing
happens and the session still starts. Fallback: paste those three files into the project's instructions.

## Vault (optional)
Skills `vault` and `promote-lesson` assume a folder of Markdown notes (e.g. Obsidian) for lessons that span
projects: `Knowledge/`, `Decisions/`, `Projects/<Name>/`. Put its path in `profile.md`, or `none` to rely on
project memory and global skills only.

## Session brief (local, optional)
`scripts/session_brief.sh` prints at most 15 lines: branch, last commit, uncommitted count, behind/ahead vs
integration, first open `- [ ]` tickets, latest gotchas. A project's `.claude/settings.json` calls it:
```json
{"hooks":{"SessionStart":[{"hooks":[{"type":"command","timeout":30,
  "command":"bash ~/.claude/scripts/session_brief.sh --repo . --integration main --tickets docs/ROADMAP.md --gotchas \"<vault>/Projects/<Name>/Gotchas.md\""}]}]}}
```

## Daily use
- Change your profile: edit `profile.md` in your copy, add one line to `CHANGELOG.md`, commit, push. Other devices pull.
- Change a shared rule or skill: change it in the template (a PR there if you can push to it), not in your copy.
  Your copy changes only `profile.md` and files of its own, so template updates never conflict.
- Template updates arrive by themselves: `.github/workflows/sync-template.yml` merges the template's `main` into your
  copy every day (Actions tab > Sync template > Run workflow to do it now). Turn it on once: repo **Settings > Actions >
  General > Workflow permissions > Read and write**. It stops with a failed run (GitHub emails you) if a merge conflicts,
  or if the update changes a workflow file; then run `git pull https://github.com/leleonad/claude-global-template main`
  once yourself, or ask Claude to. Merge your own PRs with a merge commit, not squash, so later syncs stay clean.
- Size cap: `scripts/check_size.sh` fails when the always-loaded files pass 6,000 bytes or a skill passes 5,000
  (runs on every PR). New rules come through skill `promote-lesson`, which removes a weaker line to stay under it.
- Never commit `settings.json`, `projects/`, `sessions/` or credentials; `.gitignore` is an allowlist.
