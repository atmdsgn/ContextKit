<#
.SYNOPSIS
    Downloads one skill repository or subdirectory into a project-local .agents/skills folder.

.DESCRIPTION
    Intended for public GitHub skill repositories. The script downloads a branch archive,
    validates that the selected folder contains SKILL.md, and refuses to replace an existing
    skill unless -Force is supplied. Review downloaded instructions before an agent uses them.

.PARAMETER Repository
    GitHub repository in owner/name form, for example owner/skill-repo.

.PARAMETER SkillPath
    Optional path inside the repository when the skill is not at the repository root.

.PARAMETER Name
    Optional local folder name. Defaults to the final SkillPath segment or repository name.

.PARAMETER Branch
    Git branch or tag to download. Defaults to main.

.PARAMETER Destination
    Project-local skills directory. Defaults to .agents/skills under the current directory.

.PARAMETER Force
    Replace an existing local skill folder.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[^/\s]+/[^/\s]+$')]
    [string]$Repository,

    [Parameter(Mandatory = $false)]
    [string]$SkillPath = "",

    [Parameter(Mandatory = $false)]
    [string]$Name = "",

    [Parameter(Mandatory = $false)]
    [string]$Branch = "main",

    [Parameter(Mandatory = $false)]
    [string]$Destination = ".agents\skills",

    [switch]$Force
)

$ErrorActionPreference = "Stop"

$RepoName = ($Repository -split "/")[-1]
$SkillName = if ($Name) { $Name } elseif ($SkillPath) { ($SkillPath.TrimEnd("/", "\") -split "[/\\]")[-1] } else { $RepoName }

if ($SkillName -notmatch '^[a-z0-9][a-z0-9-]{0,62}$') {
    throw "Skill name '$SkillName' must use lowercase letters, digits, and hyphens (max 63 characters)."
}

$DestinationRoot = [System.IO.Path]::GetFullPath($Destination)
$SkillDestination = Join-Path $DestinationRoot $SkillName
$TempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("contextkit-skill-" + [guid]::NewGuid().ToString("N"))
$ArchivePath = Join-Path $TempRoot "skill.zip"
$ExtractRoot = Join-Path $TempRoot "extract"
$ArchiveUrl = "https://github.com/$Repository/archive/refs/heads/$Branch.zip"

try {
    if ((Test-Path -LiteralPath $SkillDestination) -and (-not $Force)) {
        throw "Skill already exists at $SkillDestination. Pass -Force only when you intend to replace it."
    }

    New-Item -ItemType Directory -Path $TempRoot -Force | Out-Null
    Invoke-WebRequest -Uri $ArchiveUrl -OutFile $ArchivePath
    Expand-Archive -LiteralPath $ArchivePath -DestinationPath $ExtractRoot -Force

    $RepositoryRoot = Get-ChildItem -LiteralPath $ExtractRoot -Directory | Select-Object -First 1
    if (-not $RepositoryRoot) {
        throw "The downloaded archive did not contain a repository folder."
    }

    $SourceRoot = if ($SkillPath) { Join-Path $RepositoryRoot.FullName $SkillPath } else { $RepositoryRoot.FullName }
    $SkillFile = Join-Path $SourceRoot "SKILL.md"
    if (-not (Test-Path -LiteralPath $SkillFile)) {
        throw "No SKILL.md found at '$SkillFile'. Pass -SkillPath for the skill subdirectory."
    }

    if (-not (Test-Path -LiteralPath $DestinationRoot)) {
        New-Item -ItemType Directory -Path $DestinationRoot -Force | Out-Null
    }

    if (Test-Path -LiteralPath $SkillDestination) {
        Remove-Item -LiteralPath $SkillDestination -Recurse -Force
    }
    Copy-Item -LiteralPath $SourceRoot -Destination $SkillDestination -Recurse -Force
    Write-Host "Installed '$SkillName' to $SkillDestination" -ForegroundColor Green
    Write-Host "Review $SkillDestination\SKILL.md before using the skill." -ForegroundColor Yellow
}
finally {
    if (Test-Path -LiteralPath $TempRoot) {
        Remove-Item -LiteralPath $TempRoot -Recurse -Force
    }
}
