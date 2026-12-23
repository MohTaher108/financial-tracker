# financial-tracker
A financial tracking app that can analyze your bank statements using locally hosted open-weight models, providing spending reports and financial analytics.

## Setup
1. Install [uv](https://docs.astral.sh/uv/).
2. `uv sync`
3. `uv run pre-commit install`

## Data
Put real statements in `data/confidential/`. Git ignores all of `data/` except `data/mock/`, which holds made-up sample CSVs.
