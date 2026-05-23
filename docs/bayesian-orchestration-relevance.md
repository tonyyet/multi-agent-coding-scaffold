# Relevance of "Agentic AI Orchestration Should Be Bayes-Consistent"

Source: "Position: agentic AI orchestration should be Bayes-consistent", Theodore Papamarkou et al., arXiv:2605.00742v2, May 2026. (The referenced PDF is not included in this repository; see the arXiv preprint for the full paper.)

## Short Answer

The paper is directly relevant to this project. The scaffold already treats multi-agent coding as an evidence pipeline designed to resist memetic drift. This paper gives that pipeline a decision-theoretic control layer: keep beliefs over task-relevant uncertainty, update those beliefs from artifacts and agent outputs, and choose when to route, query, verify, stop, abstain, or escalate based on cost, risk, and expected value of information.

The main implication is that our current scaffold is strong on provenance and verification, but still mostly procedural. It says what records to keep and which roles to run. It does not yet make the orchestrator's uncertainty explicit enough to decide, in a repeatable way, whether another explorer, verifier, test run, model, tool call, or human review is worth the cost.

## What The Paper Argues

The paper separates LLM prediction from agentic decision making. It does not require LLMs to be Bayesian internally. Instead, it argues that the orchestration layer should behave consistently with Bayesian decision theory.

For agentic systems, that means:

- Maintain a belief state over task-level variables that matter for control.
- Treat LLM messages, tool outputs, tests, logs, reviews, and human feedback as observations.
- Update beliefs conservatively, especially when evidence sources are correlated.
- Track source reliability over time.
- Choose actions by expected utility or approximate value of information.
- Stop or escalate when confidence, risk, and cost make further autonomous work unjustified.

In the paper's code-generation example, the latent variable is whether the candidate code will pass tests. In the multi-agent discussion example, the latent variable is which hypothesis is correct. In the routing appendix, the latent variables are agent or tool competence profiles learned across tasks.

## Fit With The Current Scaffold

This project already implements several prerequisites for Bayesian orchestration:

- `templates/task-brief.md` defines acceptance criteria, risk level, constraints, write ownership, and verification commands.
- `policies/claim-provenance.md` requires material claims to point to code, tests, logs, docs, or runtime observations.
- `policies/context-sharing.md` controls when agents see each other's conclusions.
- `policies/verification-gates.md` requires acceptance criteria, command results, residual risk, and provenance checks.
- `docs/risk-model.md` already treats agent agreement as weak evidence unless grounded in artifacts.

That means the paper does not ask us to reverse direction. It mainly adds a missing decision layer above the existing records. The scaffold already captures evidence; the next step is to use that evidence to make explicit orchestration decisions.

## Useful Additions

### 1. Add An Orchestration Decision Record

The current decision record is oriented around behavior or architecture changes. We should add a smaller orchestration decision record for agent-control choices:

- Current belief or confidence state.
- Main uncertainty being reduced.
- Available next actions: stop, run test, query explorer, query verifier, ask user, escalate to human.
- Cost estimate: tokens, time, complexity, risk, or human attention.
- Expected value of more evidence.
- Decision and rationale.

This does not need formal Bayes math at first. A structured qualitative record is enough to make the decision explicit.

### 2. Extend Risk Levels With Confidence Thresholds

The risk model currently says which controls are required by low, medium, and high risk. The paper suggests adding confidence thresholds:

- Low risk: proceed after focused verification if no contradictory evidence remains.
- Medium risk: require supported acceptance criteria and no unresolved high-impact claims.
- High risk: require artifact-first verification, rollback or mitigation notes, and explicit human approval when posterior confidence remains fragile.

The threshold should not be a single universal percentage. It should be tied to consequence: auth, billing, data deletion, migrations, privacy, and public contracts need a much lower tolerance for uncertainty than isolated UI copy or tests.

### 3. Treat Verification As Evidence Acquisition

The current gate asks which commands ran and what passed. The paper reframes this as value-of-information: run the next check when it is expected to reduce decision-relevant uncertainty enough to justify its cost.

That would improve task briefs and verifier prompts. Instead of merely listing commands, we can ask:

- What uncertainty does this check reduce?
- What failure would change the decision?
- Is there a cheaper check with similar evidential value?
- Which risk remains even if this check passes?

This would prevent both under-verification and test theater.

### 4. Add Reliability Notes For Agents And Tools

The paper's reliability-weighted update is useful even if implemented informally. We can record whether a source has been reliable for this class of task:

- Explorer found the true touched module in previous tasks.
- Verifier caught issues that tests missed.
- A model or tool overstates confidence on UI, security, or concurrency work.
- A flaky test or generated report has known false-positive behavior.

Over time, those observations can support better routing: which agent to call first, when to diversify prompts, when to use a stricter verifier, and when to skip expensive paths.

### 5. Make Correlated Evidence Explicit

The paper warns that repeated agent calls can produce correlated evidence, especially when they share the same prompt, model family, repo summary, retrieval context, or prior agent conclusions. This reinforces the scaffold's memetic drift controls.

We should add correlation labels to reports or gates:

- Independent evidence: produced without seeing prior conclusions.
- Shared-context evidence: derived from the same brief, logs, or summaries.
- Dependent evidence: repeats or evaluates a previous agent's claim.
- Runtime evidence: produced by tests, tools, logs, or execution.

This would make it harder for multiple similar agent statements to masquerade as independent support.

## Where The Paper Is Less Immediately Actionable

The paper is a position paper, not a complete product design. Its formal updates require observation models that map messy agent messages to likelihoods over outcomes or hypotheses. For this project, hand-crafting those likelihoods would be premature.

The practical move is to start with typed records and outcome logs:

- Task category.
- Risk level.
- Agents or tools used.
- Commands run.
- Whether acceptance criteria were verified.
- Whether verifier found defects.
- Whether human review changed the decision.
- Whether the change was reverted or followed by a bug.

Once those records exist, we can calibrate reliability and routing rules from actual outcomes. Until then, a formal Bayesian controller would mostly encode guesses.

## Recommended Project Direction

The paper supports evolving this scaffold from a drift-resistant documentation/process kit into a lightweight orchestration-control kit.

Recommended near-term changes:

1. Add an `orchestration-decision.md` template focused on uncertainty, action choices, costs, expected information value, and stop/escalate decisions.
2. Add confidence and correlation fields to `templates/agent-report.md` or `templates/verification-gate.md`.
3. Update `docs/operating-model.md` to describe routing, stopping, and escalation as explicit decisions, not just lifecycle steps.
4. Add a policy note that agent consensus is correlated evidence unless independence is demonstrated.
5. Add an outcome log template so future routing and reliability judgments can be learned from completed tasks.

Recommended later changes:

1. Build a small validator that checks whether high-risk tasks include an orchestration decision, artifact-first verification, and residual-risk notes.
2. Track aggregate metrics: verifier defect rate, escaped bugs, reverted changes, token/time cost by risk level, and skipped verification justifications.
3. Experiment with simple routing heuristics before formal Bayesian modeling: for example, use strict path only when risk and uncertainty are both high.

## Relationship To The Tanaka Memetic Drift Paper

The Tanaka paper explains why multi-agent agreement can become self-reinforcing and unreliable. This paper explains how an orchestrator should decide under uncertainty once evidence starts arriving.

Together they point to a coherent architecture:

- Tanaka motivates context isolation, provenance, and artifact-first verification.
- Papamarkou et al. motivate explicit belief states, reliability weighting, cost-aware routing, and value-of-information decisions.

The first paper says "do not confuse consensus with proof." The second says "choose the next orchestration action based on uncertainty, evidence quality, cost, and consequence."

## Bottom Line

This paper is highly relevant, but we should adopt it operationally before mathematically. The scaffold should not jump straight to a Bayesian controller with fake precision. It should first make uncertainty, evidence dependence, source reliability, cost, and stop/escalate decisions explicit in the existing templates.

That gives us most of the practical benefit now and creates the outcome data needed for a more formal controller later.
