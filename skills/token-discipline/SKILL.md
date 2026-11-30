---
name: token-discipline
description: How to work lean on tokens and cost - reading, searching, testing, subagents, and reporting. Load before any multi-step coding, research or review task, before spawning subagents, and before running a full test suite or build.
---

# Token discipline

**Do**
- Read only files you change and their direct dependencies. Targeted grep/glob before opening anything.
- Batch independent reads/searches in one turn. Every tool call re-reads the whole context, so fewer calls = fewer tokens.
- Never print a whole log or big file: `tail`, `grep`, or the `log-reader` agent. Screenshots only when text can't show it.
- Run the single relevant test while iterating; the full suite once, at the end (or as the project says).
- Use the project's architecture map and skills instead of re-exploring the tree.
- Hand long logs to the `log-reader` agent and broad searches to `scout` (both haiku).
- Proceed on reversible, low-risk choices (helper names, file placement) and state the assumption.

**Don't**
- Re-read a file already in context; rebuild after every tiny edit.
- Refactor or reformat code you didn't need to touch.
- Add a dependency for what 5-10 lines can do.
- Invent commands, paths or APIs; if unknown, say so.
- Wake or message idle sessions for status (local: write to stream files; Projects: the coordinator reads thread state).
- Keep one thread running across many rounds: cost grows with history length. Start fresh with a short handoff.
- Spawn subagents unless the task needs it or the user asks.

**Reporting:** answer first, short; no recap of the request. Long output goes in a file, not the reply.
