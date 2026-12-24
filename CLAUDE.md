# financial-tracker

A local-only Python CLI that turns bank statements (Chase CSV exports) into categorized spending reports. Any AI step runs on a locally hosted open-weight model. Nothing leaves the machine.

## Commands
- `uv sync`: install dependencies
- `uv run ruff check --fix` / `uv run ruff format`: lint and format (pre-commit runs both on every commit, so never bypass it)

## Layout
- `financial_tracker/`: the package (flat layout)
- `data/mock/`: made-up CSVs for running the app by hand. Committed, and Claude can read them.
  Fully fictional Chase exports covering 12/01/2025 to 11/30/2026, named `Chase{last4}_Activity_{exportdate}.csv`: `1234` is checking, `0125` the main credit card, `2050` a rarely used card. Card payments in checking match the card files, and checking balances are exact.
- `data/confidential/`: real statements. Gitignored, and **off-limits to Claude**: see `.claude/rules/confidential-data.md`. Everything else under `data/` is also gitignored.
