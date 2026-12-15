# dbt + DuckDB learning starter

A Python 3.13 / uv workspace with one `.venv` and an empty dbt project.
Models, sources, seeds, tests, snapshots, and macros are deliberately left for
course exercises. No dataset, course solutions, Project 2, publishing workflows,
or generated documentation are included.

## Setup

Run from the repository root in PowerShell:

```powershell
uv sync --locked
```

This installs the project and its locked dependencies in `.venv`. `uv run`
uses this environment without manual activation. Do not create another
environment under `analytics`.

The ignored `analytics/profiles.yml` is already configured for this machine.
For a fresh clone, copy the portable example without overwriting an existing
profile, then run dbt from `analytics`:

```powershell
if (!(Test-Path analytics/profiles.yml)) {
    Copy-Item analytics/profiles.example.yml analytics/profiles.yml
}
Set-Location analytics
uv run dbt debug --profiles-dir .
uv run dbt parse --profiles-dir . --no-partial-parse
```

The example uses `../data/dev.duckdb`. You can override this with an absolute
`DUCKDB_PATH` environment variable. The local target is `dev`, schema `main`,
with four threads. No credentials or remote warehouse are required.

## VS Code

Open this repository folder and install the recommended Microsoft Python and
Python Environments extensions. The workspace selects `.venv` and enables
activation for newly opened terminals. If VS Code already remembers another
interpreter, run **Python: Select Interpreter** and choose `.venv` once.
New Windows terminals also receive the dbt project/profile directories and
database path, so `uv run dbt debug` works from the repository root.

Outside VS Code, use explicit paths from the repository root:

```powershell
uv run dbt debug --project-dir analytics --profiles-dir analytics
uv run dbt parse --project-dir analytics --profiles-dir analytics --no-partial-parse
uv run dbt ls --project-dir analytics --profiles-dir analytics
```

An empty resource list is expected until you write your own exercises.
Validation may create ignored `analytics/target`, `analytics/logs`, and
`data/dev.duckdb`. No generated docs are needed.

## Layout

```text
.venv/                         # ignored; created by uv
.vscode/                       # interpreter and terminal settings
analytics/
  dbt_project.yml
  profiles.example.yml         # portable, credential-free template
  profiles.yml                 # ignored local configuration
  analyses/
  macros/
  models/
  seeds/
  snapshots/
  tests/
data/                          # ignored contents except .gitkeep
src/dbt_duckdb_pipline/
  __init__.py
.gitignore
.python-version
pyproject.toml
README.md
uv.lock
```

## Reference and dependencies

Configuration follows [course Project 1](https://github.com/lukebarousse/dbt_Analytics_Engineering_Course/tree/main/project_1):
the `analytics` project/profile name, table materialization, DuckDB, a sibling
data directory, and four threads. Its current pyproject lists `dbt>=2.0.6`;
this starter explicitly uses dbt Core 1.12 and the
[dbt-duckdb adapter](https://pypi.org/project/dbt-duckdb/) to supply a local
DuckDB runtime. The adapter supports Python 3.13. `uv.lock` records the exact
resolved versions; Python is constrained to the 3.13 series.

The supplied workspace was empty at setup time. Git is initialized locally;
no previous history, GitHub remote, or course assets existed to preserve.
No upstream course files have been deleted or copied here. The complete course
and its history remain available at the reference repository. No remote is
configured and nothing has been pushed.


## Setup validation

Validated on 2026-12-15:

| Component | Installed version |
| --- | --- |
| Python | 3.13.18 |
| uv | 0.13.15 |
| dbt Core | 1.12.8 |
| dbt-duckdb | 1.10.1 |
| DuckDB | 1.5.6 |

- Locked dependency installation succeeded.
- Python imported the local package and DuckDB from `.venv`.
- DuckDB returned `1` for `SELECT 1`; the database has no user tables.
- `dbt debug`: all checks passed, including the local connection.
- `dbt parse --no-partial-parse`: passed.
- `dbt ls`: no project nodes, as intended. Adapter-provided macros are normal.
- The unused `models` configuration warning is expected while models are empty.
- Exactly one `pyvenv.cfg` exists, under `.venv`.
- Git ignore checks passed for the environment, profile, database, and artifacts.

VS Code activation is configured for new terminals; interactive activation
was not exercised during command-line validation.