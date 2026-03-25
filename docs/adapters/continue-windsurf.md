# Continue.dev / Windsurf

1. Register a custom command named `super-schema`.
2. Back it with the canonical prompt file.
3. Forward the entire slash-command string to the model.

Wrapper text:

```text
When the user invokes `/super-schema`, apply the canonical prompt from this repo and keep command parsing, output layout, and follow-up commands identical across environments.
```
