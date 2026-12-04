---
description: Deep check - compare the docs against the actual code and fix what drifted
---

Check the project's docs against the code itself, not against memory. Docs drift silently across sessions. `/groundwork:wrap` makes the light update at the end of a session; this is the thorough one.

First, check whether other work happened since this chat started (`git log`, other branches). Where you lack context for newer changes, only fix what you can confirm, and flag what looks stale instead of rewriting it.

**1. CLAUDE.md.** Read it, then read the main source files it describes. Fix the drift:
- commands, features, routes and behavior described in the doc match what the code does;
- things that were removed from the code are removed from the doc;
- new patterns or conventions in the code are written down;
- the file holds no session stories (those belong in `.groundwork/log/`);
- it stays under about 300 lines: move detail that matters only for one area into `docs/`, with a pointer. Move it; don't delete it.

**2. `.groundwork/status.md` and `.groundwork/decisions.md`.** Mark items the code shows are done. Flag a decision the code no longer follows, and ask whether the decision or the code is wrong; don't pick one yourself.

**3. README.md.** Change it only if how someone installs, runs or deploys the project actually changed. It is for people, not for the agent.

Finish with a short summary: what you updated and why, what you left alone on purpose, and anything that needs an answer before it can be written down.
