---
description: Give this project memory and a saved deploy recipe (run once per project)
---

Set this project up so every future chat starts with context and a deploy is one command. Work in the current project folder.

**Look before you ask.** Read what is already there: README, CLAUDE.md, build files (package.json, pyproject.toml, go.mod, Cargo.toml, Gemfile, composer.json, Makefile), deploy files (Dockerfile, docker-compose files, fly.toml, vercel.json, netlify.toml, render.yaml, Procfile, app.yaml, serverless.yml, wrangler.toml, Kubernetes or Terraform files), CI files (.github/workflows/, .gitlab-ci.yml), any scripts/ folder, `git remote -v` and `git log --oneline -15`. Ask the user only what you cannot find. If you cannot ask, write `TODO: <the question>` in the file instead.

Create the four files below. If a file already exists, do not overwrite it: add only what is missing, and say what you added.

## 1. `CLAUDE.md` at the project root

Claude Code reads this file at the start of every chat.

~~~markdown
# <Project name>
<One sentence: what this is and who uses it.>

## Run it
- Install: `<command>`
- Run locally: `<command>`
- Test: `<command>`

## Layout
- `<folder>/`: <what is in it>

## Gotchas
- <anything that would trip up someone new>

## Project memory
- Where things stand: `.groundwork/status.md`
- Decisions already made (search it before asking): `.groundwork/decisions.md`
- How to deploy: `.groundwork/deploy.md` (run `/groundwork:deploy`)
- What happened in past sessions: `.groundwork/log/`
~~~

If CLAUDE.md already exists, only add the "Project memory" section, and only if it is missing.

## 2. `.groundwork/status.md`

Where things stand, one line per item:

~~~markdown
# Status
## Needs you
- <what only the user can do or decide, or "Nothing">
## Now
- <what is being worked on, or "Nothing in progress">
## Next
- <what comes after>
## Later
- <ideas and someday items>
~~~

Fill it only from what you can see (TODOs in the code, recent commits, an unfinished branch). Do not invent work. `/groundwork:wrap` keeps it current and writes a dated session log to `.groundwork/log/`.

## 3. `.groundwork/decisions.md`

~~~markdown
# Decisions
One per line, newest at the bottom: `YYYY-MM-DD · the decision — why`.
When a decision is replaced, strike the old line (~~like this~~) and add the new one.
~~~

## 4. `.groundwork/deploy.md`

The deploy recipe. Work out how this project really deploys today, from the deploy files, CI, scripts and git history. Every block must be commands that run as written:

~~~markdown
# Deploy
Targets: <name> → <URL, or where it goes>
Ask before deploying to: <target names, for example production>

## Before you deploy
```bash
test -z "$(git status --porcelain -- . ':!.groundwork')"   # nothing uncommitted (the memory files don't count)
<run the tests or the build>
```

## Steps
```bash
<the exact deploy commands>
```

## Check it worked
```bash
<for example: curl -fsS https://example.com/health>
```

## Roll back
```bash
<how to go back to the last good version>
```

## Notes
- Secrets come from: <names of env vars, or where they are kept; never the values>
~~~

Never write a password, token or key into any of these files. Name the env var or the place it is kept instead. If the project has no deploy yet, write what you know and put `TODO:` where a step is missing.

## Finish

Tell the user, briefly: which files you made or changed, anything marked TODO, and then one question at a time for what you could not find. Do not commit. The user decides whether to commit `.groundwork/`; committing it shares the memory with teammates and other machines.
