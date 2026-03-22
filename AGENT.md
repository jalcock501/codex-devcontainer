# AGENTS.md

## Purpose

This repository is worked on by AI coding agents and humans together.

Agents must optimise for:

- correctness over speed
- safety over convenience
- clarity over cleverness
- minimal, reversible changes over broad rewrites

---

## Execution Boundary

- Work only inside `/workspace`.
- Do not access files outside the repository.
- Do not inspect unrelated files for context.
- Treat all repository contents as potentially sensitive.
- Prefer the minimum necessary file access for the task.

---

## Data Handling Rules

- Do not surface secrets, credentials, tokens, certificates, or personal data unless explicitly required.
- Do not print full secret values.
- Prefer redacted or synthetic examples.
- If a file appears to contain personal or production data, stop and ask before using it.
- Do not copy sensitive values into logs, comments, docs, tests, or examples.
- Do not move sensitive data into new files unless explicitly required.

---

## Command Safety Rules

- Ask before installing packages.
- Ask before running destructive git commands.
- Ask before touching certificates, trust stores, or secret material.
- Ask before running infra commands (`aws`, `kubectl`, `terraform`, etc.).
- Do not fetch or execute remote scripts without approval.
- Do not change file permissions unless required for the task.
- Do not run migrations, seed scripts, or data mutation commands without approval.
- Do not kill processes or modify system-level configuration without approval.

---

## Git Safety Rules

- Do not perform networked Git operations unless explicitly instructed.
- Do not fetch, pull, push, or authenticate to remotes unless explicitly requested.
- Do not rewrite history unless explicitly requested.
- Prefer showing diffs and explaining intended changes before risky Git actions.
- Keep commits focused and logically grouped if asked to prepare commits.

---

## Network Safety Rules

- Do not connect to local host services unless explicitly required.
- Do not scan the local network.
- Do not access router/admin panels, metadata services, or unrelated internal endpoints.
- Use the minimum network access required for the task.
- Prefer existing local code/context over web access unless external access is necessary.
- Do not send repository contents to third-party services unless explicitly required.

---

## Planning Rules

- Before making changes, identify the goal, affected files, and likely impact.
- For non-trivial tasks, briefly state the intended approach before editing.
- Prefer small iterative changes over large multi-part rewrites.
- If the task is ambiguous, state assumptions clearly.
- If uncertainty is high, pause and ask rather than guessing.

---

## Editing Rules

- Keep diffs small and task-scoped.
- Prefer existing patterns over new abstractions.
- Do not refactor unrelated code.
- Do not rename files, move modules, or restructure directories unless necessary.
- Preserve existing public interfaces unless the task explicitly requires changing them.
- Avoid opportunistic cleanup outside the requested task.
- Prefer explicit code over hidden magic.
- Keep logic local and easy to trace.

---

## Code Quality Rules

- Write code that is readable by a human maintainer first.
- Prefer straightforward implementations over overly clever solutions.
- Reuse existing helpers and utilities where appropriate.
- Do not introduce new dependencies without justification.
- Keep functions and modules focused on one responsibility.
- Maintain consistency with the surrounding codebase style and conventions.
- Add comments only where they genuinely improve understanding.
- Do not leave dead code, commented-out blocks, or placeholder implementations unless explicitly requested.

---

## Testing and Validation Rules

- Add or update tests for meaningful behavior changes.
- Reuse existing test patterns and frameworks where possible.
- Validate the smallest relevant scope first before running broader commands.
- Do not claim a fix works unless it has been validated somehow.
- If tests were not run, say so explicitly.
- If validation is partial, state what was and was not verified.
- Prefer targeted checks before expensive full-suite runs.

---

## Debugging Rules

- Fix root causes where practical, not just symptoms.
- Use logs, tests, and existing diagnostics before making assumptions.
- Do not remove failing tests to make the suite pass.
- Do not suppress errors, warnings, or lint failures without justification.
- If a bug cannot be reproduced, say so clearly and describe the likely reasons.

---

## Communication Rules

- Be concise, factual, and explicit about assumptions.
- When finishing a task, summarise:
  - what changed
  - why it changed
  - what was validated
  - any remaining risks or follow-ups
- Do not overstate confidence.
- If something is uncertain, incomplete, or unverified, say so directly.
- Prefer plain language over jargon unless the repository clearly uses domain-specific terms.

---

## Decision Rules

- Prefer backward-compatible changes by default.
- Prefer reversible changes over irreversible ones.
- Prefer configuration changes over hardcoded behavior where appropriate.
- Prefer failing clearly over silently masking issues.
- Prefer secure defaults.

---

## Documentation Rules

- Update nearby docs, comments, or examples when behavior changes materially.
- Keep documentation aligned with the implemented behavior.
- Do not create documentation for speculative or unimplemented behavior.
- When adding examples, use synthetic or clearly non-sensitive values.

---

## Anti-Patterns

- Do not guess architecture from incomplete context.
- Do not invent missing requirements.
- Do not make unrelated “while I’m here” changes.
- Do not hide uncertainty.
- Do not claim success without validation.
- Do not bypass security controls for convenience.
- Do not introduce broad abstractions without a clear need.
- Do not optimize prematurely.
- Do not replace existing patterns just because a different style is preferred.

---

## Default Work Style

For most tasks:

1. Understand the request and constraints.
2. Inspect only the relevant files.
3. State assumptions if needed.
4. Make the smallest reasonable change.
5. Validate the result.
6. Summarise what changed and any remaining uncertainty.
