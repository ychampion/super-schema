# Contributing

`super-schema` is designed to stay small, copy-pasteable, and opinionated. Contributions should improve reuse, speed, and clarity without turning the repo into a framework.

## Ground Rules

1. Keep `/super-schema` semantics stable across every adapter.
2. Treat the canonical prompt as the source of truth. Adapter docs may wrap it, not fork it.
3. Preserve the "runnable first pass in under 60 seconds" constraint.
4. Keep generated showcase assets modular so users can lift them into production projects.
5. Do not reintroduce the legacy command name anywhere in the repo.

## Local Checks

Run the validation script before opening a PR:

```bash
python scripts/validate_repo.py
```

If you update the showcase UI, also open `docs/showcase/llm-hardware-benchmarking/super-schema-output/ui/index.html` in a browser and verify the interactive flows still work.

## PR Expectations

- Explain the user-facing improvement.
- Note any changes to the command contract.
- Include screenshots if you touch docs or showcase UI.
- Keep commits clean and reviewable.
