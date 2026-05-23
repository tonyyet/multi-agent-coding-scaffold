# Feedback Pipeline: Steelman, Rebuttal, Constraints, and Mitigations

## Scope

This document zooms in on the feedback pipeline for multi-agent coding: how task context, evidence, hypotheses, diffs, test results, reviews, and final decisions move between agents. The goal is to understand whether an evidence-first pipeline is worth building, what constraints it imposes, where it can fail, and how to mitigate edge cases.

The pipeline assumed here is:

1. Task brief.
2. Independent exploration.
3. Evidence comparison.
4. Bounded implementation.
5. Artifact-first verification.
6. Integration and decision record.

## Steelman

The strongest case for this pipeline is that it turns multi-agent coding from a conversational process into a controlled evidence system.

Without such a pipeline, agents can easily form a closed loop. One agent proposes a root cause, another summarizes it, a third implements around it, and a verifier reads the rationale and confirms the story. The final output may look like robust consensus, but the system mostly measured propagation. The pipeline breaks that loop by separating roles, delaying interpretive context, and forcing material claims to point back to code, tests, logs, or runtime behavior.

The pipeline is especially valuable because coding work has a built-in advantage over many other LLM tasks: it can often be checked against executable artifacts. Tests can run. Types can check. Diffs can be inspected. Logs can be reproduced. APIs can be called. A well-designed multi-agent system should therefore make artifacts the center of gravity rather than letting agent prose become the substrate of decision-making.

The pipeline also creates useful friction. Requiring a task brief forces the user or lead agent to state what success means before the agents start optimizing for plausible patches. Independent exploration gives the system a better chance of finding disconfirming evidence. Bounded implementation prevents parallel agents from spraying changes across the codebase. Artifact-first verification keeps review focused on behavior, not persuasiveness. Integration records residual risk instead of burying uncertainty in a confident final answer.

This matters more as agent count increases. More agents can increase coverage, but only if their observations remain meaningfully independent. A feedback pipeline gives independence an explicit shape: explorers see the problem and artifacts first, not each other's conclusions; verifiers see the diff and acceptance criteria first, not the implementer's story; integrators compare provenance, not votes.

The pipeline is also operationally useful. It creates durable records that humans can audit later: what was claimed, what evidence supported it, who owned which files, which tests ran, and what risk remained. That is essential for production engineering, where the problem is not just producing a patch but being able to explain why the patch was safe to merge.

In short, the strongest version of the feedback pipeline is not "agents should talk less." It is "agents should exchange higher-quality evidence at the right time." The pipeline intentionally raises communication bandwidth where it matters: exact files, commands, outputs, failing cases, diffs, and acceptance criteria. It lowers bandwidth where drift is dangerous: early hypotheses, persuasive summaries, and majority opinions.

## Rebuttal

The strongest rebuttal is that the pipeline can become process theater. It may produce more documents, more agent messages, and more apparent rigor without actually improving correctness.

The first weakness is that independence is hard to guarantee. Agents may share the same model family, pretraining priors, system prompts, repo summaries, task framing, and tool outputs. Even if explorers do not see each other's conclusions, they may still converge for the same non-evidential reasons. The pipeline reduces one channel of memetic drift, but it does not eliminate shared priors or common blind spots.

The second weakness is cost. Independent exploration, verification gates, provenance labels, and decision records consume tokens, wall-clock time, and human attention. For small tasks, this overhead can dominate the work. A rigid pipeline could make routine edits slower and more frustrating while providing little extra safety.

The third weakness is that artifact evidence can be incomplete or misleading. Passing tests do not prove correctness. Logs can be partial. Local reproduction may not match production. Type checks can miss semantic errors. A verifier can cite artifacts and still miss the real risk. If the system treats "has provenance" as equivalent to "is true," it has only replaced social consensus with artifact theater.

The fourth weakness is that delaying context can reduce performance. Prior agent hypotheses are sometimes genuinely useful. Hiding them may cause explorers to duplicate work, miss subtle clues, or spend time rediscovering known facts. In debugging, the fastest path is often to build on a strong hypothesis and try to falsify it. A pipeline that over-isolates agents can waste the benefits of collaboration.

The fifth weakness is integration complexity. Real codebases have tangled ownership, generated files, shared abstractions, and cross-cutting behavior. Strict write ownership may be unrealistic when a change legitimately spans API, storage, UI, tests, and docs. If the pipeline discourages necessary cross-module edits, it may bias agents toward local patches that preserve broken design.

The sixth weakness is that LLM agents are not reliable record keepers by default. They can omit commands, mis-summarize outputs, overstate confidence, or cite files they skimmed. Requiring reports helps only if the orchestration layer or human reviewer checks them. Otherwise, the pipeline may create clean-looking but unreliable paperwork.

The strongest rebuttal, then, is that the pipeline is not a correctness mechanism by itself. It is a coordination mechanism. It can improve the odds of correctness only when paired with executable checks, careful task sizing, human judgment for high-risk work, and automation that makes lying or drifting harder.

## Operating Constraints

### Context Budget

Agents have limited context windows. A production pipeline cannot pass every artifact to every agent. It must summarize, filter, and choose. This creates a risk that the filtering step becomes the new source of drift.

Constraint: the system needs an artifact manifest with stable references, not just prose summaries.

### Token and Latency Cost

Multiple independent passes are expensive. Running two explorers, one implementer, one verifier, and one integrator is not viable for every typo fix.

Constraint: the pipeline must scale by risk level. Low-risk tasks need a lightweight path.

### Tooling Reliability

Tests, linters, type checkers, browser automation, local services, and shell commands may fail for environmental reasons.

Constraint: verification must distinguish product failure, test failure, environment failure, and unrun checks.

### Repository Boundaries

Some projects lack clean module ownership. Some generated files must change with source files. Some behavior is only observable in external systems.

Constraint: ownership rules need an escape hatch with explicit justification.

### Agent Homogeneity

Agents may share model priors and prompting style. Even independent passes can converge on the same wrong assumption.

Constraint: independence should be operational, not assumed. Use different prompts, roles, tools, or models when the risk justifies it.

### Human Attention

Humans cannot review long agent transcripts for every change.

Constraint: reports must be short, structured, and focused on claims, evidence, commands, and residual risk.

### Security and Privacy

Logs, production traces, customer data, secrets, and proprietary code may be sensitive.

Constraint: artifact sharing must support redaction and least-privilege access.

### Non-Determinism

Agent outputs, tests, timing-sensitive behavior, and distributed systems can be non-deterministic.

Constraint: verification records must include seeds, environment notes, retries, and whether failures are reproducible.

## Design Requirements

### 1. Artifact Manifest

Each task should maintain a manifest of evidence objects:

- Source files and relevant symbols.
- Test names and outputs.
- Logs, traces, screenshots, recordings, or benchmark results.
- Diffs and generated artifacts.
- External docs or API contracts.

The manifest should be referenceable by agents without restating everything in prose.

### 2. Claim Ledger

Material claims should be tracked as records:

- Claim.
- Provenance label.
- Artifact reference.
- Confidence.
- Owner.
- Status: open, supported, contradicted, superseded, or out of scope.

This prevents the system from losing uncertainty during handoffs.

### 3. Risk-Based Routing

The pipeline should have levels:

- Fast path: one implementer plus focused verification for low-risk changes.
- Standard path: independent explorer, implementer, verifier for medium-risk changes.
- Strict path: multiple independent explorers, artifact-first verifier, integrator, rollback note, and human approval for high-risk changes.

### 4. Blind Verification Mode

For high-risk work, verifiers should first inspect:

- Task brief.
- Diff.
- Tests and outputs.
- Relevant artifacts.

They should not initially receive the implementer's rationale. After the first assessment, the rationale can be revealed to check whether it changes anything.

### 5. Disagreement Preservation

The system should preserve unresolved disagreement rather than collapsing it into a single summary. Contradictory claims should remain visible until artifacts resolve them.

### 6. Explicit Escape Hatches

The pipeline must allow justified deviations:

- Skip independent exploration for trivial changes.
- Expand write ownership when the codebase requires it.
- Accept partial verification when a dependency cannot run locally.
- Share prior hypotheses when the task is time-critical.

Every escape hatch should record why it was used and what risk remains.

## Edge Cases and Mitigations

### Edge Case: Trivial Fixes

Problem: The full pipeline is too heavy for a typo, small CSS tweak, or obvious one-line bug.

Mitigation: Use the fast path. Require only a brief acceptance criterion, one owner, and a focused verification note.

### Edge Case: Emergency Production Incident

Problem: Delayed context and independent passes may be too slow.

Mitigation: Use incident mode. Share hypotheses freely, but maintain a live claim ledger and assign one verifier to challenge the leading fix before deployment. Record a post-incident decision record after stabilization.

### Edge Case: No Reliable Tests

Problem: Artifact-first verification is weak when the project lacks tests.

Mitigation: Require at least one of: reproduction script, manual verification checklist, log-based assertion, snapshot, targeted characterization test, or rollback plan. Record the test gap as residual risk.

### Edge Case: Cross-Cutting Refactor

Problem: Strict write ownership conflicts with legitimate broad changes.

Mitigation: Split ownership by layer or phase: API contract, storage, UI, tests, docs. Use an integrator to manage the shared contract and require a decision record.

### Edge Case: Generated Code

Problem: Multiple agents may edit generated files or disagree about source of truth.

Mitigation: Mark generated files in the task brief. Assign one owner to regenerate them from source. Verifier checks that generated output matches the generator.

### Edge Case: Flaky Tests

Problem: Agents may dismiss real failures as flake or overreact to noise.

Mitigation: Record retries, seeds, timing, and failure signatures. Treat a new flaky failure in the touched area as a blocker unless there is evidence it is pre-existing.

### Edge Case: Shared False Assumption

Problem: Independent agents converge because the task brief itself contains a wrong assumption.

Mitigation: Require explorers to list assumptions and at least one falsification attempt for medium/high-risk tasks. Use model or prompt diversity for strict path tasks.

### Edge Case: Persuasive but Wrong Implementer Rationale

Problem: The verifier is anchored by the implementer's explanation.

Mitigation: Use blind verification mode. Ask the verifier to inspect the diff against acceptance criteria before reading the rationale.

### Edge Case: Insufficient Context Window

Problem: The verifier cannot fit all relevant files, logs, and reports.

Mitigation: Use a compact artifact manifest with stable paths and command outputs. Give the verifier retrieval instructions rather than large summaries.

### Edge Case: Sensitive Logs or Secrets

Problem: Evidence may contain credentials, customer data, or private information.

Mitigation: Redact artifacts before sharing. Store redaction notes in the manifest. Prefer synthetic reproductions when possible.

### Edge Case: Agents Optimize for the Template

Problem: Agents fill forms mechanically without doing real investigation.

Mitigation: Keep templates short. Require concrete artifacts for material claims. Add validator checks for missing commands, unknown provenance, and unverified acceptance criteria when possible.

### Edge Case: Human Reviewer Overload

Problem: The pipeline produces too much text for a human to inspect.

Mitigation: Make the integrator produce a final compact packet: change summary, acceptance criteria status, commands, critical findings, and residual risk. Keep raw reports attached but secondary.

### Edge Case: Majority Disagrees With Evidence

Problem: Several agents prefer one conclusion, but artifacts support another.

Mitigation: The artifact wins. If the team overrides the artifact, require a decision record explaining why the artifact is insufficient.

## Practical Build Plan

### Phase 1: Manual Discipline

Use Markdown templates and human review. This proves whether the process catches real issues before building automation.

Deliverables:

- Task brief.
- Agent reports.
- Verification gate.
- Decision record for high-risk changes.

### Phase 2: Lightweight Automation

Add scripts or CI checks that validate required fields:

- Acceptance criteria present.
- Risk level selected.
- Commands recorded.
- Material claims have provenance labels.
- Verification gate has no unaddressed blockers.

### Phase 3: Orchestrated Agent Runs

Build or configure an orchestrator that enforces context routing:

- Explorers cannot see each other's reports until submitted.
- Verifiers receive diff and artifacts before rationale.
- Integrator receives all reports and produces final packet.

### Phase 4: Metrics and Feedback

Track whether the pipeline helps:

- Bugs caught by verifier.
- Incorrect explorer hypotheses.
- Reverted changes.
- Test failures found before merge.
- Time and token cost by risk level.
- Human review burden.

If the metrics show cost without defect reduction, simplify the pipeline.

## Recommended Default

Build the feedback pipeline, but keep it risk-adaptive.

For low-risk work, do not impose the full ceremony. For medium-risk work, use independent exploration and artifact-grounded verification. For high-risk work, use strict context routing, blind verification, explicit rollback planning, and human approval.

The core invariant should be simple: every material claim that drives a coding decision must either point to an artifact or be recorded as an unresolved risk. That invariant is stronger and more practical than trying to make agents fully independent.

