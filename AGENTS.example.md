# Project Agent Instructions

Use this as the root `AGENTS.md` for a coding project that uses multiple agents. Replace bracketed placeholders before relying on it.

## Project Context

- Project: [name]
- Primary languages/frameworks: [languages and frameworks]
- Package/build system: [commands]
- Critical user-facing surfaces: [APIs, UI routes, jobs, CLIs]
- High-risk areas: [auth, billing, data deletion, migrations, cryptography, permissions]

## Engineering Bias

- Prefer small, localized changes over broad churn.
- Preserve existing module boundaries unless the task clearly requires restructuring.
- Identify the owning module before editing code.
- Prefer domain abstractions over expanding generic shared utilities.
- Separate policy from mechanism when changes touch both.
- Add human-readable documentation after each module update when behavior or ownership changes.

## Multi-Agent Operating Rules

- Independent exploration happens before agents read each other's conclusions.
- Material claims must cite artifacts: file paths, line references, tests, commands, logs, traces, or runtime observations.
- Agent consensus is not a merge criterion. Tests, code review, and reproducible behavior are the authority.
- Assign disjoint write ownership before implementation starts.
- Do not ask an agent to "agree with" or "validate" another agent's reasoning. Ask it to check artifacts against acceptance criteria.
- For high-risk changes, use blind verification: the verifier receives the task, diff, tests, and relevant artifacts, but not the implementer's rationale unless needed.

## Standard Roles

- Explorer: read-only investigation and evidence collection.
- Implementer: bounded code changes in assigned files or modules.
- Verifier: artifact-grounded review of diff, tests, and behavior.
- Integrator: final conflict resolution, provenance check, and release notes.

## Required Task Brief

Every non-trivial task starts with:

- Problem statement.
- Acceptance criteria.
- Known constraints.
- Allowed write areas.
- Verification commands.
- Risk classification: low, medium, or high.

Use `templates/task-brief.md` from the scaffold.

## Verification Commands

Replace these placeholders with project-specific commands:

```powershell
[lint command]
[typecheck command]
[unit test command]
[integration test command]
```

If a command cannot be run locally, record why and identify the remaining risk.

## Documentation Rule

When a module's behavior, ownership, or public contract changes, update the nearest human-readable documentation: README, module docs, comments for non-obvious logic, API docs, migration notes, or decision records.

