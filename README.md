# groundwork

Memory and one-command deploys for Claude Code.

- **Every chat starts knowing where your project stands.** You don't re-explain the project, past decisions or how it deploys.
- **Deploys are one command.** The deploy steps are worked out once and saved. After that, every deploy runs them, checks the site is really up, and logs the result.
- **Replies are easy to read.** They're in plain words, open with the answer, and ask one question at a time with a recommendation.

## Install (about 2 minutes)

You need Claude Code, and access to this repo (accept the GitHub invite).

```bash
claude plugin marketplace add cqdence/groundwork
claude plugin install groundwork@groundwork
```

Then restart Claude Code, open it in a project, and run:

```
/groundwork:setup
```

If the first command can't reach the repo, run `gh auth login` (or set up an SSH key for GitHub) and try again.

### Or let your agent do it

Paste this into Claude Code:

> Install the Claude Code plugin from the GitHub repo cqdence/groundwork: run `claude plugin marketplace add cqdence/groundwork` then `claude plugin install groundwork@groundwork`. Tell me when to restart, and then run `/groundwork:setup` in this project.

## The commands

| Command | When | What it does |
|---|---|---|
| `/groundwork:setup` | Once per project | Reads the project and writes `CLAUDE.md` (if missing), the status, the decisions file and the deploy recipe. It only asks what it can't find. |
| `/groundwork:start` | Start of a session | Shows what needs you and what's in progress, checks which items are already done, and says what happened last time. |
| `/groundwork:remember <thing>` | Any time | Saves a fact, a decision or a to-do in the right file, so you never explain it twice. |
| `/groundwork:deploy [target]` | To ship | Runs the checks and the saved steps, confirms the site is up, and logs it. If a step had to change, it fixes the recipe. |
| `/groundwork:review` | After a big change | Lists what you must do by hand (keys, DNS, settings) and what the change means for users. |
| `/groundwork:wrap` | End of a session | Writes the session log and updates the status, decisions and docs. |
| `/groundwork:advise [topic]` | When rethinking | Steps back: where things stand, the options, and a recommendation. |
| `/groundwork:update-docs` | Now and then | Checks the docs against the actual code and fixes what drifted. |

You don't need to run `/groundwork:start` for the basics. Every new chat already reads the project's status by itself.

## What it keeps in each project

| File | What |
|---|---|
| `CLAUDE.md` | How the project works. Claude Code reads it at the start of every chat. |
| `.groundwork/status.md` | Where things stand: Needs you, Now, Next, Later. |
| `.groundwork/decisions.md` | Choices already made and why, one per line, so they don't get asked again. |
| `.groundwork/deploy.md` | The deploy recipe: checks, steps, how to confirm it worked, how to roll back. |
| `.groundwork/deploy-log.md` | One line per deploy: when, what, whether it worked, how long it took. |
| `.groundwork/log/` | One file per day: what each session did and why. |

These are plain text files. Commit `.groundwork/` to share the memory with teammates or other machines, or add it to `.gitignore` to keep it to yourself. No secrets go in them: the deploy recipe names environment variables, never their values.

## Update

```bash
claude plugin marketplace update groundwork
claude plugin update groundwork@groundwork
```

Then restart Claude Code.

## Remove

```bash
claude plugin uninstall groundwork@groundwork
```

Your project files stay where they are.

---

For whoever changes this repo: raise `version` in `plugin/.claude-plugin/plugin.json` with every change, or `claude plugin update` won't pick it up.
