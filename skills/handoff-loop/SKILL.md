---
name: handoff-loop
description: Use when the user says "continue", "keep building", "keep improving", "pick up where you left off", "read handoff and keep going", "I hit my usage limit, continue", or asks that another Claude Code or Codex session be able to continue if tokens run out; also when starting long multi-turn work on a project with a HANDOFF.md.
---

# Handoff loop

## Overview

`HANDOFF.md` in the project root is the project's memory between sessions and between agents (Claude Code, Codex). Any agent must be able to continue from it alone, without asking the user. Write it **before** risky work and **after** each verified step, because a usage limit can cut the session at any moment.

## The file: exact layout

Keep it in this shape. "Resume here" is overwritten each time; the log is append-only, **newest entry at the top**.

```markdown
# Handoff: <project>
Read this first. Any agent (Claude Code, Codex) can continue from this file alone.

## Rules
- Commits: <local commit after each verified step | ask first>. Never push without the user asking.
- Run/verify: <exact commands, e.g. `rojo serve`, `pytest -q`, `node scripts/build.js`>
- <other standing project rules the user gave, one line each>

## Resume here (updated <YYYY-MM-DD HH:MM>)
- State: <what works now, in one or two lines>
- In progress: <task> — <done so far>; uncommitted files: <paths or "none">
- Next step: <one concrete action the next agent starts with>
- Blocked on the user: <question, or "nothing">

## Queue
1. <next item, highest value first> — done when: <check>
2. ...
Ideas, not approved: <items the user floated but did not ask for>

## Log (newest first)
### <YYYY-MM-DD HH:MM> <short title>
- Changed: <files / behavior>
- Verified: <command or playtest + result>   <!-- REQUIRED: "not verified" if not -->
- Commit: <the commit's message title, or "uncommitted">   <!-- the sha doesn't exist yet when you write this; git log finds it by title -->
- Learned: <gotcha or what failed, or "-">
```

Every slot gets a real value. A `<placeholder>` left in the file is a question the next agent will have to ask the user.

## The loop

1. **Orient (read-only).** Read `HANDOFF.md`, then `git status`, `git log --oneline -5`, `git diff --stat`, and the project's `CLAUDE.md` / `AGENTS.md`.
   - No `HANDOFF.md` → create it from the git log, README and diff.
   - `HANDOFF.md` in another shape → convert it to this layout once; keep every old fact as a Log entry dated "before <today>", with `Verified: not verified (inherited)` for claims you can't check.
   - Commits rule: copy it from `CLAUDE.md` / `AGENTS.md` if one is there; otherwise ask the user once.
2. **Reconcile.** If git disagrees with "Resume here" (extra uncommitted files, missing commit), the repo is the truth: fix "Resume here" now, before building.
3. **Pick** the top Queue item (or the "Next step"). One item at a time.
4. **Build, then verify** with the Rules' run/verify command or a playtest.
5. **Record**: add a Log entry, rewrite "Resume here", update the Queue. Then commit per the Commits rule; include `HANDOFF.md` in the commit.
6. **Repeat** from step 3 while the request covers it: "continue where you left off" covers the in-progress task; "keep building / keep improving" also covers the approved Queue. Stop and ask when the next item is an unapproved idea, spends or publishes something, or needs the user's input; write that question in "Blocked on the user".

## Commit rule

- `Commits: local after each verified step` → commit (never push) without asking.
- `Commits: ask first` or no rule → finish the step, then ask once with a drafted message.
- Unverified work is never committed as "done"; record it as `Verified: not verified`.

## Common mistakes

| Mistake | Fix |
|---|---|
| Rewriting the whole file each time, losing history | Overwrite only "Resume here"; prepend to the Log |
| Only updating at the end of the turn | Update after every verified step; a cutoff can come any time |
| "Started on X" with no files or state | Name the uncommitted files and what is done vs half-done |
| Building an idea the user only floated | Keep it under "Ideas, not approved" and ask |
| Depending on CLAUDE.md, memory or skills | Codex reads none of these; put needed rules in `## Rules` |
| Newest entries at the bottom of a long log | Newest first, so the reader sees current state without scrolling |
