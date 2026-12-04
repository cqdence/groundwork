---
description: Mid-session check - what you must do by hand, and how this session's changes affect the system
argument-hint: [optional note]
---

Review this session's changes and surface what matters. Use it after a big piece of work, or before `/groundwork:wrap`. A note from the user, if any: $ARGUMENTS

**1. What you must do by hand**

Look through the changes and the conversation for anything a person has to do outside the code. A normal deploy doesn't count; that is `/groundwork:deploy`. Look for:
- keys, tokens or accounts to create;
- settings in another service (DNS, OAuth apps, permissions, billing);
- environment variables to add to production;
- one-time data migrations;
- information needed from someone else.

List each as a numbered item: **what** to do, **where** (the service, URL or file), and **why**, with enough context to act on it a week from now without rereading this chat. If there is nothing: "Nothing to do by hand beyond a normal deploy."

**2. What changed for people using it**

Describe how this session's changes alter what the system does, not a file-by-file list:
- what works differently now;
- what is possible now that wasn't before;
- what could go wrong: new risks, edge cases, things not tested yet;
- what got more reliable.

Lead with the biggest change. Write it the way you'd brief a colleague.

**3. To carry forward** (leave out if empty)

Debt taken on, limits accepted for now, and work deferred to keep the scope small. `/groundwork:wrap` moves these into `.groundwork/status.md`.
