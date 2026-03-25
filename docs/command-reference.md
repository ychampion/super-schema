# Command Reference

## Primary Command

```text
/super-schema "<description>" [--variations N] [--db postgres|sqlite|mysql] [--ui tailwind|shadcn|plain] [--github user/repo] [--no-seed] [--iterate]
```

## Flags

| Flag | Purpose | Default |
| --- | --- | --- |
| `--variations N` | Generate `N` alternative schema and UI approaches. | `3` |
| `--db postgres|sqlite|mysql` | Target database dialect. | `sqlite` |
| `--ui tailwind|shadcn|plain` | Target UI style and dependencies. | `tailwind` |
| `--github user/repo` | Create or push the generated output to GitHub. | disabled |
| `--no-seed` | Skip example data generation. | seed enabled |
| `--iterate` | Keep the first pass active for refinement. | disabled |

## Follow-up Commands

```text
/super-schema iterate "<change>"
/super-schema regenerate-ui "<style>"
/super-schema add-variation "<approach>"
/super-schema export <framework>
```

## What a Good First Pass Should Include

- a domain map
- 15-30+ entities
- 100-200+ fields
- 20-40 relationships
- numbered SQL schema files
- realistic seed data
- Mermaid ERD and flow diagrams
- interactive browser UI
- 3+ variations
- a README with setup and production next steps

## Example Invocations

```text
/super-schema "LLM hardware benchmarking platform with models, accelerators, benchmarks, hardware configs, inference runs, quality scores, and user dashboards"
```

```text
/super-schema "Personal finance tracker with accounts, transactions, categories, budgets, recurring bills, and investment portfolio" --variations 5 --db postgres
```

```text
/super-schema "SaaS customer onboarding flow with teams, users, permissions, feature flags, billing, and usage analytics" --ui shadcn
```

## Decision Policy

- Ask one clarifying question only if a missing assumption would materially break the prototype.
- If the user does not answer quickly, proceed with a clearly stated default.
- Keep the first pass shippable and refine through follow-up commands.
