---
name: promote-lesson
description: Turn a recurring mistake into a rule, or move a lesson that applies to more than one project into the shared layer (vault Knowledge note, global skill, core.md/projects.md line), within a hard size cap. Load when a saved `lesson:` comes up a second time, when a lesson would bite another project, when the user says "promote this", or when reviewing repeated Gotchas.
---

# Promote a lesson

Rule: a fact true for 2+ projects lives globally. Procedure: global skill in `~/claude-global/skills/`.
Knowledge/fact: `<vault>/Knowledge/<topic>.md` (vault path in `profile.md`; with no vault, a global skill or
`core.md` line instead).

1. Search first: grep `<vault>/Knowledge/` and `~/claude-global/skills/` for the topic.
2. Exists: edit it in place (small targeted edit). Missing: create one note/skill for the topic
   (a skill needs a precise "Load before ..." description).
3. Replace the project entry (Gotchas line or project-memory fact) with a one-line link: `- <heading>: see [[Knowledge/<topic>]]` (or the skill name).
4. Global skill edited: one line in `~/claude-global/CHANGELOG.md` (`YYYY-MM-DD skill: change`), then commit.
5. Report in one line what moved where.

## Lesson to rule (the lesson loop)
A `lesson:` in project memory that comes up a second time (same project or another) becomes a rule:
1. Pick the narrowest home that would have prevented it: the project's memory or CLAUDE.md < a skill (loads only when
   needed) < `projects.md` < `core.md` (loads on every turn of every session). Prefer a skill.
2. Write it as one imperative line, at most 200 characters, with the reason in a few words. Skip it if the harness
   already enforces it or an existing line covers it: sharpen that line instead.
3. Run `bash scripts/check_size.sh`. Caps: `profile.md` + `core.md` + `projects.md` <= 6,000 bytes together (they are
   re-read on every call); any `SKILL.md` <= 5,000. Over the cap: one in, one out. Merge two lines or drop the weakest
   one, and name the dropped line to the user.
4. Shared files go to the template (see `core.md`, Edits); open a PR, one line in `CHANGELOG.md`
   (`YYYY-MM-DD lesson: <rule>`), and mark the memory entry `promoted: <file>`. The user approves the PR.

Batch review (monthly or when the user asks): list repeated headings across `Projects/*/Gotchas.md`, plus project-memory
files marked `promote: yes` or repeated `lesson:` entries, as candidates (a `scout` pass locally); the user approves which to promote. Promote nothing unapproved in batch mode.
