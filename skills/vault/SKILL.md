---
name: vault
description: Rules for reading and writing the user's notes vault (e.g. Obsidian; path in profile.md) - project folders, Gotchas, Decisions, Architecture, cross-project Knowledge, sync conflicts, and the end-of-session promotion check. Load before reading project context from the vault, before writing any vault note, and at the end of a session that produced lessons or decisions.
---

# Vault (path: `profile.md`, Settings)

Long-term memory across sessions and projects; CLAUDE.md is short-term working rules. One source per fact.
If `profile.md` says `Vault: none`, skip the vault: project memory and global skills cover it.

```
<vault>/
  README.md  Glossary.md
  Knowledge/            # cross-project lessons and patterns, one note per topic
  Decisions/            # cross-project decisions
  Projects/_template/   # copy for a new project
  Projects/<Name>/      # Architecture.md, Gotchas.md, Decisions/, Sessions/ (Name = repo folder name)
```

**In Claude Projects:** project memory replaces `Projects/<Name>/Gotchas.md` and `Decisions/` for that project;
don't copy facts between the two. The vault keeps only `Knowledge/` and cross-project `Decisions/`. Reach it
through the user's linked computer (folder access) or a cloud-drive connector, and only when a task needs it.
Unreachable: write the lesson to project memory with the line `promote: yes` and carry on.

**Read** (local) before feature-level work: the project's `Gotchas.md` and `Architecture.md`, plus any `Knowledge/`
note on the topic. Cheaper than re-deriving context.

**Write** after finishing work:
- Non-trivial decision: `Decisions/<yyyy-mm-dd>-<title>.md` (decision, alternatives, why).
- Recurring breakage: append to `Gotchas.md`. Structural change: update `Architecture.md` in place.
- Use `[[wikilinks]]`. No session noise (routine edits, passing runs). Never record ideation the user said not to.

**Synced folders** (Google Drive, iCloud, Dropbox): last-write-wins; conflicts become `(1)` files. Re-read a note
right before editing, make small targeted edits (append, don't rewrite), one decision = one new file. If the vault
is unreachable, say so and proceed.

**End of session:** for each new lesson ask "would this bite another project?" If yes, skill `promote-lesson`.
