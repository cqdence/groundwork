#!/usr/bin/env bash
# At the start of each chat, put the project's status into Claude's context.
# Prints nothing, and never blocks, when the project has no .groundwork/status.md.
[ -t 0 ] || cat >/dev/null 2>&1   # the hook's input; not needed
dir="${CLAUDE_PROJECT_DIR:-$PWD}"
status="$dir/.groundwork/status.md"
[ -f "$status" ] || exit 0
echo "Project memory, from .groundwork/status.md:"
echo
head -n 60 "$status"
if [ -f "$dir/.groundwork/decisions.md" ]; then
  printf '\nDecisions already made are in .groundwork/decisions.md: search it before asking the user something.\n'
fi
if [ -f "$dir/.groundwork/deploy.md" ]; then
  printf 'The deploy recipe is .groundwork/deploy.md: deploy with /groundwork:deploy.\n'
fi
exit 0
