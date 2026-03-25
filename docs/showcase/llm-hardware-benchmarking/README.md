# Showcase: LLM Hardware Benchmarking Platform

This showcase is the first public `super-schema` output published inside the repo.

It models a benchmarking platform for:

- model families and deployable model variants
- accelerator vendors, SKUs, and hardware topologies
- benchmark suites, benchmark cases, datasets, and quality metrics
- experiment batches, inference runs, measurements, and scorecards
- dashboards, alerts, saved views, and audit history

## What To Open

- [Generated output README](./super-schema-output/README.md)
- [Interactive UI](./super-schema-output/ui/index.html)
- [Variation comparison](./super-schema-output/variations/comparison.html)
- [Diagram overview](./super-schema-output/diagrams/index.html)

## Why This Example

The domain is a good stress test for `super-schema` because it combines:

- dense many-to-many relationships
- operational telemetry and product analytics
- human-facing dashboards and admin controls
- normalized entities plus denormalized leaderboard views
- enough moving parts to prove the output is more than a toy mock
