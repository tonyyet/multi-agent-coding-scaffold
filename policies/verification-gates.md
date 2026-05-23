# Verification Gates Policy

## Purpose

Ensure coding decisions are validated by artifacts rather than agent agreement.

## Required Checks

Every verification gate should answer:

- Did the patch satisfy the acceptance criteria?
- Were relevant tests added or updated?
- Which commands were run?
- What were the results?
- What behavior was manually checked, if any?
- What risk remains?

## Gate Levels

### Low

- Run focused tests or checks.
- Review diff for scope.
- Confirm no unrelated churn.

### Medium

- Run focused and relevant broader checks.
- Verify public/module boundary behavior.
- Confirm documentation updates where needed.
- Record residual risk.

### High

- Run full relevant suite where practical.
- Use blind or artifact-first verification.
- Confirm rollback or mitigation path.
- Require human approval before release.

## Blocking Conditions

- Acceptance criteria are ambiguous.
- Material claims lack provenance.
- Verification commands were skipped without explanation.
- Diff touches unowned high-risk areas.
- Tests fail and failures are not explained as pre-existing or unrelated.

