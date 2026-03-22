# AGENTS.md

## Execution Boundary
- Work only inside `/workspace`.
- Do not access files outside the repository.
- Do not inspect unrelated files for context.
- Treat all repository contents as potentially sensitive.
- Prefer the minimum necessary file access for the task.

## Data Handling Rules
- Do not surface secrets, credentials, tokens, certificates, or personal data unless explicitly required.
- Do not print full secret values.
- Prefer redacted or synthetic examples.
- If a file appears to contain personal or production data, stop and ask before using it.

## Command Safety Rules
- Ask before installing packages.
- Ask before running destructive git commands.
- Ask before touching certificates, trust stores, or secret material.
- Ask before running infra commands (`aws`, `kubectl`, `terraform`, etc.).
- Do not fetch or execute remote scripts without approval.

## Network Safety Rules
- Do not connect to local host services unless explicitly required.
- Do not scan the local network.
- Do not access router/admin panels, metadata services, or unrelated internal endpoints.
- Use the minimum network access required for the task.

## Coding Rules
- Keep diffs small and task-scoped.
- Prefer existing patterns over new abstractions.
- Do not refactor unrelated code.
- Add or update tests for meaningful behavior changes.
- Clearly state assumptions when architecture or intent is unclear.
