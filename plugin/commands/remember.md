---
description: Save a fact or a decision so you never have to explain it again
argument-hint: <what to remember>
---

Save this so every future chat knows it: $ARGUMENTS

If nothing came after the command, save the most important thing the user told you or decided in this chat, and say what you saved.

Put it in the right place (get today's date with `date +%F`):

- **A choice with a reason** ("we use Postgres, not Mongo, because..."): add a line at the bottom of `.groundwork/decisions.md`: `YYYY-MM-DD · the decision — why`. If it replaces an older line, strike the old one (`~~...~~`) and fix anything in `CLAUDE.md` or `.groundwork/status.md` that still says the old thing.
- **A fact about how the project works** (a command, a gotcha, where something lives): add it to the right section of `CLAUDE.md`.
- **Something to do**: add it to `.groundwork/status.md` under Now, Next or Later.

If the file you need does not exist yet, create it in the format `/groundwork:setup` uses. Keep each entry to one line.

Reply with one line: what you saved and where.
