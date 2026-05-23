# Operating Model

## Goal

Make multi-agent coding work reproducible, reviewable, and resistant to self-reinforcing agent agreement.

## Lifecycle

### 1. Brief

Create a task brief with problem, acceptance criteria, constraints, allowed write areas, and verification commands. Do not include a speculative root cause unless it is clearly marked as a hypothesis.

### 2. Explore

Run one or more explorers independently. Explorers are read-only. They should identify relevant files, contracts, tests, and failure evidence. They should not propose broad refactors unless the evidence requires it.

### 3. Compare Evidence

Compare artifacts rather than conclusions. Prefer claims backed by local code, tests, logs, or runtime behavior. If two explorers disagree, preserve both hypotheses until implementation or verification resolves them.

### 4. Implement

Assign one implementer a bounded write area. The implementer owns the patch and must keep changes localized. If the task requires touching a second module, record why in the report.

### 5. Verify

Run a verifier against the task brief, diff, and verification commands. For high-risk changes, hide the implementer's rationale at first and ask the verifier to inspect artifacts directly.

### 6. Integrate

The integrator checks that claims have provenance, write ownership was respected, tests were run or explicitly skipped, and documentation was updated where needed.

## Decision Rules

- Prefer reproducible evidence over agent confidence.
- Prefer local tests over broad reasoning.
- Prefer narrow patches over generic shared utilities.
- Prefer explicit risk notes over silent assumptions.
- Do not merge because a majority of agents agree.

## Minimum Records

For each non-trivial task, keep:

- Task brief.
- Agent reports.
- Handoff notes when ownership changes.
- Verification gate.
- Decision record for behavior, architecture, or public contract changes.

