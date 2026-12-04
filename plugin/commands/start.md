---
description: Start a session - load where the project stands and what needs you
---

Open a working session. Read first; the only file you may change is `.groundwork/status.md`, in step 3.

1. **The project.** Read `CLAUDE.md`. Say in 2 or 3 lines what this is and where it stands.
2. **Where things stand.** Read `.groundwork/status.md`. Show "Needs you" first, then Now as a `- [ ]` checklist, then Next in one line. If there is no status file, say so, suggest `/groundwork:setup`, and stop.
3. **Check that each item still holds.**
   - An item that waits on something (an approval, a decision, "blocked on X"): search `.groundwork/decisions.md` for it. If a later decision removed the reason it waits, the item is dead: take it out of status.md and say so.
   - An item you can check by reading (git log, a file, a command's output, a URL): check it. If it is done, mark it done instead of asking.
4. **Last session.** Read the top of the newest file in `.groundwork/log/` (the first 40 lines or so, never the whole file). Say in 1 or 2 lines what happened last time.
5. **Work in progress.** Run `git status --short` and `git log --oneline -5`. Mention uncommitted changes, or a branch that isn't the main one.

Then ask once: "Anything here already done since last time?" If the user says yes, update status.md.

End with one line: "Ready to pick up <the top Now item>." or, if nothing is in progress, "What are we working on?" Keep the whole brief to one screen.
