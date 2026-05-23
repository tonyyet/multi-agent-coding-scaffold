# Context Sharing Policy

## Purpose

Reduce memetic drift by controlling when agents see each other's conclusions.

## Rules

- Exploration should start from the task brief and repository artifacts, not prior agent summaries.
- Do not share another agent's diagnosis with an explorer unless the task is explicitly a follow-up verification.
- Share raw artifacts early: failing tests, logs, stack traces, diffs, screenshots, benchmark outputs, and relevant files.
- Share interpretations later, after independent evidence has been collected.
- Mark hypotheses as hypotheses.

## Allowed Early Context

- Problem statement.
- Acceptance criteria.
- Reproduction steps.
- Exact error output.
- Relevant file paths if already known from a concrete artifact.
- Constraints such as "do not edit generated files."

## Delayed Context

- Other agents' diagnoses.
- Proposed root causes.
- Preferred implementation approach.
- Architecture opinions.
- Reviewer conclusions.

## High-Risk Tasks

For high-risk work, use artifact-first verification. The verifier should receive:

- Task brief.
- Diff.
- Test commands and outputs.
- Relevant logs or traces.

The verifier should not receive the implementer's persuasive rationale until after it records an initial artifact-based assessment.

