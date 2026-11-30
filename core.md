# Core rules (local sessions and Claude Projects)

"The user" is the person described in `profile.md`. Their preferences there win over these defaults.

- Secrets (passwords, keys, .env, config imports) are never printed, quoted or committed.
- Downloads, new tools/executables, system-settings changes, and anything touching live data or a live DB:
  only when the user asks.
- Think first, simplest solution, surgical diffs, verify before calling done. Unsure on a reversible step: take the
  likeliest reading and say which. Unsure on an irreversible one: ask.
- Never present an estimate as a fact: measure it, or label it "estimate" (a claimed "few seconds" once measured 66 s).
- When the user states a hard product rule ("must never rotate"), save it to project memory that same turn.
- Before installing to or measuring a connected device (e.g. a phone over adb: `adb devices -l`, check the model),
  confirm which device it is: another one may be plugged in.
- Edits to these global files: `profile.md` only in your copy. Every other file in the template named in `profile.md`
  when you can push there (your copy pulls it automatically), else in your copy. One CHANGELOG.md line, then commit.
- Lessons: when the user corrects a mistake, or a fix took 2+ tries, save a one-line `lesson:` to project memory.
  Seen before (this or another project): run skill `promote-lesson` to turn it into a rule.
