# Claim Provenance Policy

## Purpose

Make it clear which claims come from artifacts and which come from agent inference.

## Provenance Labels

- `code`: source file, symbol, or line reference.
- `test`: test name, assertion, fixture, or test output.
- `runtime`: log, trace, stack, metric, screenshot, or reproduced behavior.
- `docs`: project documentation, external specification, or API contract.
- `agent`: another agent's statement.
- `inference`: reasoning that connects artifacts but is not directly observed.
- `unknown`: claim lacks support and should not drive implementation.

## Rules

- Material claims need a provenance label.
- `agent` claims must be backed by another label before they become implementation drivers.
- `inference` claims must state the artifacts they connect.
- `unknown` claims should be resolved, scoped out, or recorded as risk.

## Material Claims

A claim is material when it affects:

- Root cause.
- File ownership.
- Public behavior.
- Data model or migration behavior.
- Security or permission behavior.
- Test expectations.
- Release or rollback plan.

