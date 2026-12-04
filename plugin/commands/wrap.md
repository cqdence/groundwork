---
description: End a session - log what happened, update status, decisions and docs
argument-hint: [optional note]
---

Close this session so the next one picks up cleanly. A note from the user, if any: $ARGUMENTS

Read `.groundwork/status.md`, `.groundwork/decisions.md` and `CLAUDE.md` first. If `.groundwork/status.md` does not exist, say so and suggest `/groundwork:setup` instead.

1. **Session log.** Append to `.groundwork/log/YYYY-MM-DD.md`, dated by the day the work was done (`date +%F`; create the folder and file if missing). Several sessions on one day go in one file, each under `## HH:MM · <one-line title>`. Write:
   - What changed, as behavior (what works differently), not a list of files, and why.
   - Decisions made, and approaches tried and dropped, with the reason.
   - Manual steps someone still has to do outside the code (keys, DNS, settings in another service).
   - Open questions.

   The log is the only place a session's story is told. Every other file describes how things are now.
2. **Status** (`.groundwork/status.md`): remove what this session finished. Add what is new or still open, one line each: "Needs you" for what only the user can do or decide, then Now, Next and Later. Don't remove an item another session added unless you can see it is done.
3. **Decisions** (`.groundwork/decisions.md`): add one line for each choice made this session that someone might otherwise ask about again: `YYYY-MM-DD · the decision — why`. **If it replaces an older decision**, strike the old line (`~~...~~`; keep it, never delete it) and, in the same change, fix every place that still states the old rule: CLAUDE.md, status.md, README, docs. A new rule recorded while the old one still stands somewhere else is the exact failure this file exists to stop. Old log entries are history; leave them as they are.
4. **CLAUDE.md**: add what a fresh chat would need about how the project works now (a command, a gotcha, a new part). No session stories.
5. **Trim.** Keep the files every chat loads lean: CLAUDE.md under about 300 lines, and status.md's Now under about 20 items. Move detail that matters only for one area into a file under `docs/`, and leave a one-line pointer. Move it; don't delete it.

Reply in five lines or fewer: what you logged and changed, and anything that needs the user. Don't commit unless the user asks.
