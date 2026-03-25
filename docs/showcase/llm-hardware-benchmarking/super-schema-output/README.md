# super-schema-output

Generated from:

```text
/super-schema "LLM hardware benchmarking platform with models, accelerators, benchmarks, hardware configs, inference runs, quality scores, and user dashboards"
```

## Domain Map

| Domain | Purpose | Representative Tables | UI Surfaces |
| --- | --- | --- | --- |
| Workspace Platform | Multi-tenant ownership, people, and permissions | `organizations`, `users`, `workspaces`, `workspace_members` | team switcher, members, ownership |
| Benchmark Catalog | Canonical benchmark definitions and datasets | `benchmark_suites`, `benchmark_cases`, `datasets`, `quality_metrics` | suite library, case explorer |
| Model Registry | Models and deployable variants | `model_families`, `model_variants` | model pages, scorecards |
| Hardware Catalog | Accelerators, regions, and host topologies | `accelerator_vendors`, `accelerator_skus`, `regions`, `hardware_configs` | fleet explorer, capacity cards |
| Runtime Stack | Software and serving profiles | `software_stacks`, `runtime_profiles` | runtime presets, rollout compare |
| Execution | Batches, runs, artifacts, and accelerator slots | `experiment_batches`, `inference_runs`, `run_accelerators`, `artifacts` | live runs, batch drill-down |
| Metrics | Latency, throughput, quality, cost, and sustainability | `run_measurements`, `run_quality_scores` | dashboards, charts, leaderboards |
| Product Surfaces | Dashboards, saved views, and alerts | `dashboards`, `dashboard_widgets`, `saved_views`, `alerts` | home dashboard, alerts inbox |
| Governance | Traceability and mutation history | `audit_log`, `tags`, `run_tags` | audit stream, tagging, review |

## Deliverables

- `schema/01_platform.sql` to `schema/04_analytics.sql`: normalized SQL plus read views
- `seed.sql`: realistic reference data and generated run telemetry
- `ui/`: browser prototype with an in-memory API, charts, search, CRUD, and variation switching
- `variations/`: three alternate schema and UI directions
- `diagrams/`: Mermaid ERD and user-flow diagrams with a live renderer

## Schema Summary

- 29 tables across platform, catalog, execution, and governance domains
- 3 read-optimized views for scorecards, leaderboards, and daily rollups
- timestamped operational entities with soft deletes and version counters where mutation is expected
- explicit foreign keys and indexes for common read paths

## Setup

### SQLite

```bash
sqlite3 super-schema.db ".read schema/01_platform.sql" ".read schema/02_catalog.sql" ".read schema/03_execution.sql" ".read schema/04_analytics.sql" ".read seed.sql"
```

### Browser Prototype

Open `ui/index.html` directly in a browser. No backend is required.

## Variations

| Variation | Schema Bias | UI Bias |
| --- | --- | --- |
| `v1` | analytics mart with aggressive rollups | operator wall |
| `v2` | event-sourced benchmark ledger | research notebook |
| `v3` | tenant-first SaaS workspace | executive decision cockpit |

## Next Steps

### How to turn this into production code in < 2 hours

1. Pick the winning variation and freeze its public data contracts.
2. Convert the numbered SQL files into your migration tool.
3. Replace the in-memory API with a service boundary that returns the same shapes.
4. Port the UI into your chosen framework without rewriting the product model.
5. Keep the denormalized views as the basis for production dashboards and exports.
