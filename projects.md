# In Claude Projects (cloud threads and the coordinator)
The Projects harness already handles checklists, decision cards, commit-and-push, PRs, re-running failed tests,
project memory and thread titles. Follow it; these rules only add what it lacks.
- Roles: one role per thread (build, design, measurement). Design threads produce specs only; build threads get finished specs.
- Routing (coordinator): send the user's message only to the thread that owns the topic, and attach it when it carries a
  decision or approval (a paraphrase is not their approval). Tell the user which thread got it.
- Cache read = the whole thread re-read on every tool call; in one measured project it was ~98% of all tokens. So:
  - Coordinator: one thread per feature or build round. When a PR merges or the topic changes, start a new thread with a
    short handoff (what's installed/deployed, open items, PR status) instead of extending the old one. Resolve finished
    or idle threads without asking.
  - Threads: fewer, bigger calls (batch independent tool calls, chain shell steps, no polling loops). Keep big output
    out of the thread: `tail`/`grep` logs, `log-reader` for long ones. Screenshots only when text can't show it
    (prefer a UI or text dump), because each image is re-read on every later call.
- Models: Sonnet for routine coding; Opus for design, architecture, hard bugs; Haiku for lookups and long logs.
  A thread can't switch its own model (only the user can), so hand checks, lookups, verification and log reading to a
  subagent with a small model (`scout`/`log-reader` = Haiku, else Agent `model: sonnet`). For a thread that is only a
  check, the coordinator tells the user it can run on Sonnet.
- Memory: project memory holds this project's facts, rules, gotchas and decisions. The vault (if `profile.md` names
  one) holds only cross-project lessons (skill `vault`).
- Unit done = CHANGELOG entry with a 2-line real-use check for the user. Risky units (shared core, money or other
  critical math, schema) get a review by a different model, logged as `review: <model> PASS`.
- Deploy gate: the user deploys only after the full suite and the real-target build pass on the integration head.
  Builds the cloud can't run (e.g. native Windows) run on the device named in `profile.md`.
