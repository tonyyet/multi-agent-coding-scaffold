# Contributing

Thank you for considering a contribution to the Multi-Agent Coding Scaffold.

## How to Contribute

1. **Open an issue** first to discuss the change you'd like to make. This avoids wasted effort if the change is out of scope.
2. **Fork the repository** and create a branch for your change.
3. **Make your changes**, keeping them focused and well-documented.
4. **Run the validation script** to verify scaffold integrity:
   ```bash
   pwsh ./scripts/validate-scaffold.ps1
   ```
5. **Open a pull request** with a clear description of the change and any related issue numbers.

## What We're Looking For

- Improvements to prompts, templates, or policies that reduce memetic drift.
- New templates for common multi-agent patterns.
- Better documentation or clearer explanations.
- Examples of the scaffold adapted to real projects.
- Bug fixes, better validation, or automation that makes the process easier to follow.

## What to Avoid

- Changes that weaken provenance requirements or artifact-grounded verification.
- Adding language-specific defaults (the scaffold should stay project-agnostic).
- Overly complex automation that defeats the purpose of lightweight, auditable records.

## Code of Conduct

Be respectful and constructive. This is a research-level tool, and disagreement about approach is expected — but it should be grounded in evidence, just like the scaffold demands of its agents.
