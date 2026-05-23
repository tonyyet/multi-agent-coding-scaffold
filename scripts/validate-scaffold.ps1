Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot

$requiredFiles = @(
    "README.md",
    "AGENTS.example.md",
    "LICENSE",
    "CONTRIBUTING.md",
    ".gitignore",
    "docs/bayesian-orchestration-relevance.md",
    "docs/feedback-pipeline-steelman-rebuttal.md",
    "docs/operating-model.md",
    "docs/risk-model.md",
    "policies/context-sharing.md",
    "policies/claim-provenance.md",
    "policies/verification-gates.md",
    "policies/write-ownership.md",
    "prompts/explorer.md",
    "prompts/implementer.md",
    "prompts/verifier.md",
    "prompts/integrator.md",
    "templates/task-brief.md",
    "templates/agent-report.md",
    "templates/handoff.md",
    "templates/verification-gate.md",
    "templates/decision-record.md",
    "scripts/validate-scaffold.ps1",
    ".github/PULL_REQUEST_TEMPLATE.md",
    ".github/ISSUE_TEMPLATE/bug-report.md",
    ".github/ISSUE_TEMPLATE/feature-request.md"
)

$missing = @()
foreach ($file in $requiredFiles) {
    $path = Join-Path $root $file
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        $missing += $file
    }
}

if ($missing.Count -gt 0) {
    Write-Error ("Missing required scaffold files:`n" + ($missing -join "`n"))
}

$empty = @()
foreach ($file in $requiredFiles) {
    $path = Join-Path $root $file
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { continue }
    if ((Get-Item -LiteralPath $path).Length -eq 0) {
        $empty += $file
    }
}

if ($empty.Count -gt 0) {
    Write-Error ("Empty scaffold files:`n" + ($empty -join "`n"))
}

$requiredTerms = @{
    "README.md" = @("Quick Start", "Default Workflow", "Drift-Resistant Rules")
    "AGENTS.example.md" = @("Multi-Agent Operating Rules", "Verification Commands")
    "docs/feedback-pipeline-steelman-rebuttal.md" = @("Steelman", "Rebuttal", "Edge Cases and Mitigations")
    "docs/risk-model.md" = @("memetic drift", "Required Controls by Risk")
    "policies/claim-provenance.md" = @("Provenance Labels", "Material Claims")
    "templates/verification-gate.md" = @("Acceptance Criteria", "Provenance Check")
    "LICENSE" = @("MIT")
    "CONTRIBUTING.md" = @("How to Contribute", "Code of Conduct")
}

foreach ($entry in $requiredTerms.GetEnumerator()) {
    $path = Join-Path $root $entry.Key
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { continue }
    $content = Get-Content -LiteralPath $path -Raw
    foreach ($term in $entry.Value) {
        if ($content -notmatch [regex]::Escape($term)) {
            Write-Error "Required term '$term' missing from $($entry.Key)"
        }
    }
}

Write-Host "Scaffold validation passed: $($requiredFiles.Count) files checked."
