---
description: Step back and rethink direction, with the whole project in view
argument-hint: [topic]
---

Step back from building to rethink the design, the direction or the priorities. Topic, if given: $ARGUMENTS

**1. Load the whole picture.** Read `CLAUDE.md`, `.groundwork/status.md`, `.groundwork/decisions.md` and the last 2 or 3 files in `.groundwork/log/`. Understand what the system does and for whom, how it was built and why, where it is heading, and what was tried and dropped. Ground everything below in what you read, not in guesses.

**2. Frame it.**
- With a topic: say where it sits in this project ("You're asking about X. Here's how it fits today...").
- Without one: name the 2 or 3 biggest open questions (a design choice that is causing friction, competing priorities, debt close to a tipping point, an opportunity recent work opened up, an assumption that may no longer hold) and ask which one to explore.

**3. Advise.**
- **Where it stands:** how it works now and why it was built this way, citing decisions or log entries.
- **Tensions:** what works and what is creating friction. Be honest about trade-offs that have piled up.
- **Options:** 2 to 4 real paths, each with its cost stated plainly. Include doing nothing if that is viable.
- **Recommendation:** what you would do and why. Challenge an earlier decision if the evidence supports it. Directness beats diplomacy here.

Don't plan the implementation; that happens in a normal session once a direction is chosen.

**4. Record it** (only if the user decides). Offer to add the decision to `.groundwork/decisions.md`, and to update status.md or CLAUDE.md if it changes priorities or the design. "I need to think about it" is a fine ending.
