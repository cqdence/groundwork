---
description: Deploy with the saved recipe, check it worked, and log it
argument-hint: [target, for example production or staging]
---

Deploy this project to: $ARGUMENTS (if that is empty, use the first target in `.groundwork/deploy.md`).

1. Read `.groundwork/deploy.md`. If it does not exist, work it out first the way `/groundwork:setup` step 4 says, show it to the user, and get a yes before the first deploy.
2. Run "Before you deploy". If a check fails, stop and say which one failed and why. Do not work around a failing test.
3. If the target is listed under "Ask before deploying to", ask "Deploy <short commit> to <target>?" and wait for a yes, unless the user already said yes in this message.
4. Run "Steps" exactly as written. Note the start time.
5. Run "Check it worked". If it fails, show the output, say plainly that the deploy did not work, and offer the "Roll back" steps. Do not roll back without a yes.
6. Add one line to `.groundwork/deploy-log.md` (create it if missing): `YYYY-MM-DD HH:MM · <target> · <short commit> · ok or failed · <minutes> min · <note>`.
7. If a step was wrong or missing and you had to change it to get the deploy through, fix `.groundwork/deploy.md` so the next deploy goes straight through, and tell the user what you changed.

Reply in a few lines: deployed or not, what the check showed, and how long it took.
