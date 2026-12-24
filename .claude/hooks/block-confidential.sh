#!/usr/bin/env bash
# PreToolUse hook for Bash: block any command with a path that goes through a folder
# named `confidential` (e.g. data/confidential/, where real statements live).
# A speed bump, not a wall: deny rules and the confidential-data rule are the main guard.
# Exit code 2 blocks the command; stderr is shown to Claude.
input=$(cat)
cmd=$(printf '%s' "$input" | python3 -c 'import json,sys; print(json.load(sys.stdin)["tool_input"]["command"])' 2>/dev/null) || cmd="$input"
if printf '%s' "$cmd" | grep -Eq '/confidential([^[:alnum:]_.-]|$)|(^|[^[:alnum:]_.-])confidential/'; then
  echo "Blocked: this command references a 'confidential' path. Claude never reads or runs anything on real data in data/confidential/; use data/mock/." >&2
  exit 2
fi
exit 0
