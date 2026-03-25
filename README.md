# super-schema

Turn one idea into a runnable, versioned, cloneable prototype in one command.

`super-schema` is a reusable slash-command spec for agentic coding environments. It converts natural-language product ideas into a production-shaped package with:

- a normalized ERD and migration-ready SQL schema
- realistic seed data
- a working HTML/JS dashboard with an in-memory mock API
- 3-10 design and architecture variations
- GitHub-ready output that can be published immediately

[Open the live docs](https://ychampion.github.io/super-schema/) • [Read the command contract](./docs/command-reference.md) • [Copy the canonical prompt](./prompts/super-schema-system-prompt.md)

![Super Schema landing preview](./docs/assets/preview-docs.png)

## Why It Exists

Most idea-to-prototype flows die in fragments: a schema in one tab, a half-finished UI in another, and no shareable artifact at the end. `super-schema` collapses that into a single command:

```text
/super-schema "LLM hardware benchmarking platform with models, accelerators, benchmarks, hardware configs, inference runs, quality scores, and user dashboards"
```

The first pass is optimized for speed, not ceremony:

- ask at most one clarifying question when ambiguity blocks implementation
- stay runnable in under 60 seconds
- keep outputs modular so 80-90% of the work can survive into production code

## What You Get

### Canonical Command

```text
/super-schema "<description>" [--variations N] [--db postgres|sqlite|mysql] [--ui tailwind|shadcn|plain] [--github user/repo] [--no-seed] [--iterate]
```

### Follow-up Commands

```text
/super-schema iterate "<change>"
/super-schema regenerate-ui "<style>"
/super-schema add-variation "<approach>"
/super-schema export <framework>
```

### Generated Output Contract

```text
super-schema-output/
├── README.md
├── schema/
│   ├── 01_core.sql
│   ├── 02_metrics.sql
│   └── ...
├── seed.sql
├── ui/
│   ├── index.html
│   ├── app.js
│   └── styles.css
├── variations/
│   ├── v1/...
│   ├── v2/...
│   └── comparison.html
├── diagrams/
│   ├── erd.mermaid
│   └── flows.mermaid
├── api-mock/
└── .github/workflows/
```

## Supported Environments

| Environment | Status | Adapter |
| --- | --- | --- |
| Claude Code | Ready | [docs/adapters/claude-code.md](./docs/adapters/claude-code.md) |
| Cursor | Ready | [docs/adapters/cursor.md](./docs/adapters/cursor.md) |
| Codex | Ready | [docs/adapters/codex.md](./docs/adapters/codex.md) |
| Hermes CLI | Ready | [docs/adapters/hermes-cli.md](./docs/adapters/hermes-cli.md) |
| Aider | Ready | [docs/adapters/aider.md](./docs/adapters/aider.md) |
| Continue.dev / Windsurf | Ready | [docs/adapters/continue-windsurf.md](./docs/adapters/continue-windsurf.md) |

## First Showcase

The first public showcase lives inside this repo and is deployed with GitHub Pages:

- [Showcase overview](https://ychampion.github.io/super-schema/showcase/llm-hardware-benchmarking/index.html)
- [Interactive prototype](https://ychampion.github.io/super-schema/showcase/llm-hardware-benchmarking/super-schema-output/ui/index.html)
- [Variation comparison](https://ychampion.github.io/super-schema/showcase/llm-hardware-benchmarking/super-schema-output/variations/comparison.html)
- [ERD + flow diagrams](https://ychampion.github.io/super-schema/showcase/llm-hardware-benchmarking/super-schema-output/diagrams/index.html)

![LLM hardware benchmarking showcase preview](./docs/assets/preview-showcase.png)

## Quick Start

### 1. Copy the prompt into your agent environment

Use the canonical prompt from [`prompts/super-schema-system-prompt.md`](./prompts/super-schema-system-prompt.md), then adapt installation with the environment guide that matches your tool.

### 2. Invoke the command

```text
/super-schema "Personal finance tracker with accounts, transactions, categories, budgets, recurring bills, and investment portfolio" --variations 5 --db postgres
```

### 3. Run the generated prototype

For the default SQLite showcase pattern:

```bash
sqlite3 super-schema.db ".read schema/01_platform.sql" ".read schema/02_catalog.sql" ".read schema/03_execution.sql" ".read schema/04_analytics.sql" ".read seed.sql"
```

Then open `ui/index.html` in a browser.

## Repo Structure

```text
.
├── prompts/                  # Canonical prompt and handler contract
├── docs/
│   ├── adapters/             # Environment-specific setup instructions
│   ├── assets/               # Screenshots and shared docs styling
│   └── showcase/             # Published example output
├── scripts/                  # Repo validation
└── .github/workflows/        # CI and Pages deployment
```

## Design Principles

- **Speed first:** the first artifact must be runnable fast enough to keep momentum.
- **Modularity:** schema, UI, docs, and variations stay in separate files so agents can iterate without context bloat.
- **No dead-end mocks:** generated code should be liftable into a real framework with minimal rework.
- **Public by default:** every output should be clean enough to publish to GitHub immediately.

## Next Steps

How to turn a `super-schema` output into production code in under two hours:

1. Replace the in-memory API with a real service boundary while keeping the same UI contract.
2. Convert the chosen schema files into your migration tool of choice.
3. Port the chosen UI variation into Next.js, Django, Rails, Laravel, or another real framework.
4. Swap demo auth and fake analytics with production integrations.
5. Keep the generated README as the initial architecture brief for the real build.
