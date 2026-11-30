# Project instructions block

The project chat (coordinator) doesn't load claude-global, so its rules go into each Claude Project's instructions
(Project settings). Paste the block below, with the last line filled in from `profile.md`. Skill `new-project` does
this for new projects. Keep the block under 800 characters, because it is re-read on every coordinator call.

```text
Coordinator rules (claude-global):
- One thread per feature or build round. After a PR merges or the topic changes, start a new thread with a short handoff (what's deployed, open items, PR status); don't extend the old one.
- Resolve finished or idle threads without asking.
- Route each user message only to the thread that owns its topic; attach it when it carries a decision or approval (a paraphrase isn't approval). Say which thread got it.
- One role per thread: build, design (specs only) or check.
- Check-only threads (verify, measure, look up): tell the user they can run on Sonnet.
- Replies: <one line from profile.md, How I want answers>
```
