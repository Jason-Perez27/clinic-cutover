# Clinic Cutover

A simulated healthcare data migration: moving a small clinic from its old patient system to a new one, proving the data arrived safely, and handling the support tickets that follow.

> The clinic, its staff and all patients are fictional. No real patient data is used.

**Status:** Milestone 2 of 5, investigating and migrating the exports.

## Milestones

| # | Milestone | Output |
|---|---|---|
| 1 | Discover | Requirements, open questions, migration decisions |
| 2 | Migrate | Raw exports loaded into PostgreSQL, cleaned, with every repair logged |
| 3 | Validate | SQL reconciliation and a go/no-go report |
| 4 | Connect | Records converted to FHIR, plus reads from Epic's public FHIR sandbox |
| 5 | Support | Six prioritized tickets with root causes, fixes and customer replies |

## Repository layout

| Path | Contents |
|---|---|
| `docs/` | Discovery notes, decisions, reports |
| `sql/` | Schema, quality rules, reconciliation queries |
| `src/` | Python loading, conversion and API code |
| `tickets/` | Support investigations |

## Run the database

Requires Docker Desktop.

1. Copy `.env.example` to `.env` and choose a local password.
2. Run `docker compose up -d`.
3. Run `docker compose exec db psql -U clinic -d clinic -c "select version();"`.

The third command should print a PostgreSQL version.
