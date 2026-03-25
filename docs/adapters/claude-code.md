# Claude Code

1. Create `.claude/commands/super-schema.md`.
2. Paste the canonical prompt from [`../../prompts/super-schema-system-prompt.md`](../../prompts/super-schema-system-prompt.md).
3. Prepend this short wrapper:

```md
When the user runs `/super-schema`, treat the rest of the line as the command input and follow the canonical prompt exactly.
```

Use the command as:

```text
/super-schema "LLM hardware benchmarking platform"
```
