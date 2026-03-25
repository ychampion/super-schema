# Hermes CLI

1. Add a slash-command alias named `super-schema`.
2. Point the alias at the canonical prompt.
3. Ensure the CLI forwards the entire raw command string, including flags, to the handler.

Minimal wrapper:

```text
Recognize `/super-schema` and run the canonical `super-schema` system prompt against the full input line.
```
