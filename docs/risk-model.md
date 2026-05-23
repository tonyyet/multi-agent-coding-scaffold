# Risk Model

## Background

Tanaka's memetic drift result says that interacting LLM agents can converge because early sampled outputs become evidence for later agents. In a coding project, this means repeated agent agreement can reflect copied framing rather than independent verification.

This scaffold treats multi-agent work as an evidence pipeline. The goal is not to prevent collaboration; it is to control when context is shared and require material claims to be grounded in artifacts.

## Failure Modes

### Propagated Diagnosis

An early agent names a likely cause. Later agents inherit that diagnosis and search around it, creating false confidence.

Control: independent first-pass exploration and claim provenance.

### Vague Handoff Drift

A short summary leaves out commands, exact files, or observed behavior. The receiving agent fills gaps with plausible assumptions.

Control: evidence-rich handoffs with file paths, commands, and outputs.

### Majority Vote Collapse

Multiple agents select the same answer because they share context, prompt shape, model priors, or prior agent outputs.

Control: artifact-grounded decision records and verification gates.

### Overlapping Writes

Parallel implementers edit the same files or abstractions, then converge on accidental structure during conflict resolution.

Control: explicit write ownership and integrator review.

### Rationale-Led Review

A verifier reads a persuasive explanation and checks whether the story sounds right instead of checking the diff.

Control: blind or artifact-first verification.

## Risk Levels

Low risk: isolated change with narrow blast radius, existing tests, no persistent data or security impact.

Medium risk: shared module, public API, background job, performance-sensitive path, or unclear test coverage.

High risk: auth, permissions, billing, data deletion, migrations, cryptography, privacy, public contracts, deployment infrastructure, or irreversible operations.

## Required Controls by Risk

Low risk:

- One implementation owner.
- At least one relevant local verification command.
- Agent report with evidence.

Medium risk:

- Independent explorer before implementation.
- Explicit write ownership.
- Verifier report against acceptance criteria.
- Decision record if public behavior changes.

High risk:

- Two independent explorers when practical.
- Blind or artifact-first verifier.
- Full verification gate.
- Rollback or mitigation note.
- Human review before release.

