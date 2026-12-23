# financial-tracker

A local-only Python CLI that turns bank statements (Chase CSV exports) into categorized spending reports. Any AI step runs on a locally hosted open-weight model. Nothing leaves the machine.

## Commands
- `uv sync`: install dependencies
- `uv run ruff check --fix` / `uv run ruff format`: lint and format (pre-commit runs both on every commit, so never bypass it)

## Layout
- `financial_tracker/`: the package (flat layout)
- `data/mock/`: made-up CSVs for running the app by hand. Committed, and Claude can read them.
- `data/confidential/`: real statements. **Never read, search or open anything here.** It's gitignored, and the harness denies Claude reads. Everything else under `data/` is also gitignored.
