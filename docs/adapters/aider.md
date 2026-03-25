# Aider

Use `super-schema` as a reusable prompt preset or shell alias that injects the canonical instructions into the session before running the command.

Suggested pattern:

```bash
aider --message-file prompts/super-schema-system-prompt.md
```

Then send:

```text
/super-schema "Customer onboarding analytics workspace"
```

Keep the slash-command text intact so the prompt can parse the requested flags.
