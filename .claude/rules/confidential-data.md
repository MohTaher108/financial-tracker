# Confidential data

Real bank statements live in `data/confidential/` and must never reach Claude's context.

- Never read, search, list or open anything under `data/confidential/`, whether with tools, Bash, scripts or subagents.
- Never run the app or any script on real data. Its output would bring transactions into the conversation. Use `data/mock/` only; the user runs the app on real data themselves.
- The CLI should default to `data/mock/`, so running it without arguments never touches real data.
- If a task seems to need real data, stop and ask the user.

A deny rule and a Bash hook in `.claude/settings.json` enforce this as a backstop. They don't make it OK to try.
