# Cursor

1. Create `.cursor/rules/super-schema.mdc` or a reusable command snippet in your team prompt library.
2. Paste the canonical prompt from [`../../prompts/super-schema-system-prompt.md`](../../prompts/super-schema-system-prompt.md).
3. Add this router note at the top:

```text
When the user message starts with `/super-schema`, parse it using the documented flag grammar and execute the canonical workflow.
```

Cursor does not require a second, forked prompt. Keep the command semantics identical to the canonical contract.
