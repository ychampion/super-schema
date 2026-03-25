# Codex

1. Store the canonical prompt in a reusable instruction file or skill bundle.
2. Register `/super-schema` in the host environment so it forwards the full line to the model.
3. Keep the source of truth in [`../../prompts/super-schema-system-prompt.md`](../../prompts/super-schema-system-prompt.md).

Recommended wrapper:

```text
If a user message begins with `/super-schema`, switch into the `super-schema` workflow and obey the canonical prompt without renaming files or commands.
```
