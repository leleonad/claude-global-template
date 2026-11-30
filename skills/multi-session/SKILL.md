---
name: multi-session
description: Local sessions only (not Claude Projects). Protocol for several Claude sessions working on one repo in parallel - streams, worktrees, file ownership, modes, the PM role, start/finish steps, and reporting via CHANGELOG. Load before starting work in a project that has a ROADMAP/streams setup, when acting as PM, when handing work to another stream, or when setting up parallel local sessions.
---

# Multi-session protocol (local sessions)

In Claude Projects the coordinator and threads replace this protocol; see `projects.md` in claude-global.

The project's `docs/ROADMAP.md` names the streams, worktrees, branches, ports/test DBs and modes.
Project-specific rules there win over this file.

## Layout
- One stream = one session = one git worktree (`<wt-root>/<stream>`) on branch `stream/<stream>`.
- One integration branch; the main checkout is integration only: never test or edit there.
- Each stream has `docs/streams/<stream>.md`: **Current** (first, ≤5 lines: in progress, next, blockers), scope, status, next steps, *Requests*, handoff log, *Last synced* commit.
- **Modes:** active = works normally. On demand = changes nothing until the user gives it a task, then returns to
  on demand. Only the user (or the PM with their OK) changes a mode.
- Keep it slim: few streams, reports only in CHANGELOG/stream files.

## PM role
- Distributes work (tickets into the owning stream file) and verifies; doesn't do the work itself.
- "Take over" = route tickets to owners. Track what is actually done before assigning more.
- Never message idle sessions for updates (costly); they read their stream file on next start.

## Start
1. Read ROADMAP and only the **Current** section of your stream file, then the vault project `Gotchas.md` (+ `Architecture.md` if touching structure).
2. Read CHANGELOG entries since *Last synced*; `git log --oneline <last synced>..<integration>` and read the
   diffs of commits touching files you'll change.
3. Merge integration into your branch before editing.

## While working
- Stay in scope. Another stream's files: small additive edits only; bigger goes to its *Requests*
  (name the owner, offer the user a handover message).
- Test only in your own worktree with its own ports/test DB. Never touch live data.

## Finish each unit
1. Merge integration in, build, run targeted tests (full suite when shared core changed, per ROADMAP).
   Full suite runs once; on failure rerun only the failed tests. Long logs go to the `log-reader` agent.
   Risky units (shared core, money/combat math, schema): independent review by a session on a different
   model, logged as `review: <model> PASS`.
2. Append a CHANGELOG entry (format at top of that file; never edit old entries): what changed, interfaces,
   tests run, heads-ups, and a ≤2-line real-use check for the user (what to do, what they should see); their
   result goes in the stream file.
3. Fast-forward merge into integration. Update your stream file (status, next, *Last synced*).
4. Uncommitted work is invisible to other sessions: commit before you stop.

## Deploy gate
The user deploys only when, on the current integration head, the full suite passed **and** the build for the
real target platform passed (e.g. a native Windows build when the user runs Windows; Linux tests don't prove it).
Builds/tests for the gate never run in the live folder.

## Session lifecycle (the user never has to ask for a handoff)
- At the end of every finished topic or unit, the session updates its **Current** section (PM: `docs/streams/pm.md`).
- Fresh session when: a new day, a switch to an unrelated topic, or after a context compaction. Say in one line:
  "Good point for a fresh session — handoff written."
- The user starts it with just "morning" or "continue <stream>"; the session reads **Current** and carries on.

## One PM mode (default)
The user talks to one PM session. The PM starts stream work as background agents (one per stream worktree),
and the user never manages sessions.
- Ticket = the agent's whole context: stream/worktree, goal, success checks, the exact files/sections to
  read (nothing else), tests, and what to return (summary, tests, real-use check, questions).
- Dependent tickets: continue the same agent (SendMessage) so it keeps context. Unrelated: fresh agent.
- Max 2 agents at once, never two on the same files.
- PM picks the model per ticket: Opus for design-heavy/shared-core work, math, hard bugs; Sonnet for clear,
  well-specified tickets; Haiku for search, logs, summaries. Reviewer model differs from builder.
- Agents return questions instead of asking the user; the PM asks and continues the agent.
