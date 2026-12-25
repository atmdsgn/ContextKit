<#
.SYNOPSIS
    Validates the starter kit's required files, links, and agent template size.
#>

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$StarterRoot = Split-Path -Parent $PSScriptRoot
$RequiredFiles = @(
    "README.md",
    "USAGE.md",
    "templates\AGENTS.md",
    "templates\PRD.md",
    "templates\context-pack.json",
    "prompts\00-prd-to-context-pack.md",
    "skills\prd-context-pack\SKILL.md",
    "scripts\copy-to-project.ps1",
    "scripts\install-skill.ps1",
    "templates\docs\CONTEXT.md",
    "templates\docs\REQUIREMENTS.md",
    "templates\docs\USER-FLOWS.md",
    "templates\docs\API.md",
    "templates\docs\SECURITY.md",
    "templates\docs\OPERATIONS.md"
)

$Missing = @($RequiredFiles | Where-Object { -not (Test-Path -LiteralPath (Join-Path $StarterRoot $_)) })
if ($Missing.Count -gt 0) {
    throw "Missing required starter-kit files: $($Missing -join ', ')"
}

$AgentPath = Join-Path $StarterRoot "templates\AGENTS.md"
$AgentLineCount = @(Get-Content -LiteralPath $AgentPath).Count
if ($AgentLineCount -gt 150) {
    throw "templates/AGENTS.md has $AgentLineCount lines; keep it at 150 or fewer."
}

$ManifestPath = Join-Path $StarterRoot "templates\context-pack.json"
$null = Get-Content -Raw -LiteralPath $ManifestPath | ConvertFrom-Json

Write-Host "Starter kit validation passed ($($RequiredFiles.Count) required files; AGENTS.md $AgentLineCount lines)." -ForegroundColor Green
