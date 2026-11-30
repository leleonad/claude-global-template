---
name: promote-lesson
description: Move a lesson that applies to more than one project out of a project's Gotchas or project memory into the shared layer - a vault Knowledge note (facts) or a global skill (procedures). Load when a lesson would bite another project, when the user says "promote this", or when reviewing repeated headings across Projects/*/Gotchas.md.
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

Batch review (monthly or when the user asks): list repeated headings across `Projects/*/Gotchas.md`, plus project-memory
files marked `promote: yes`, as candidates (a `scout` pass locally); the user approves which to promote. Promote nothing unapproved in batch mode.
