# Prepare a repo for the chained-agent workflow. Execute this; do not open it.
# Creates workflow/ folders and map.html, gitignores workflow/evidence/, and
# copies the skill into the project for Claude Code and Cursor agents.
# Never overwrites plan.md, lock.md, map.html, prompts, artifacts or qa files.
[CmdletBinding()]
param(
  [string]$Project = (Get-Location).Path,
  [switch]$NoSkillCopy,
  [switch]$UpgradeLegacy
)
$ErrorActionPreference = "Stop"
$SkillDir = (Resolve-Path (Split-Path -Parent $PSScriptRoot)).Path

if (-not (Test-Path $Project -PathType Container)) { throw "seed-project.ps1: not a directory: $Project" }
$Root = (Resolve-Path $Project).Path
$Wf = Join-Path $Root "workflow"

if ((Test-Path (Join-Path $Wf "rulebook.md")) -and -not $UpgradeLegacy) {
  [Console]::Error.WriteLine("seed-project.ps1: $Wf\rulebook.md exists: this is a legacy chained-agent project. Its own skill copy stays in charge. Re-run with -UpgradeLegacy to switch it to this version.")
  exit 3
}

foreach ($d in "prompts","artifacts","qa","evidence") {
  New-Item -ItemType Directory -Force -Path (Join-Path $Wf $d) | Out-Null
}

$map = Join-Path $Wf "map.html"
if (-not (Test-Path $map)) {
  Copy-Item (Join-Path $SkillDir "map/map.html") $map
  Write-Output "map -> $map"
} else {
  Write-Output "map kept: $map"
}

$gi = Join-Path $Root ".gitignore"
$has = (Test-Path $gi) -and ((Get-Content $gi) -contains "workflow/evidence/")
if (-not $has) {
  $prefix = ""
  if ((Test-Path $gi) -and (Get-Item $gi).Length -gt 0) {
    $raw = [System.IO.File]::ReadAllText($gi)
    if (-not $raw.EndsWith("`n")) { $prefix = "`n" }
  }
  [System.IO.File]::AppendAllText($gi, $prefix + "workflow/evidence/`n")
  Write-Output "gitignore += workflow/evidence/"
}

if (-not $NoSkillCopy) {
  foreach ($rel in ".claude/skills/chained-agent-workflow", ".cursor/skills/chained-agent-workflow") {
    $dest = Join-Path $Root $rel
    if ((Test-Path $dest) -and ((Resolve-Path $dest).Path -eq $SkillDir)) { Write-Output "skill already at $dest"; continue }
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -Recurse -Force (Join-Path $SkillDir "*") $dest
    Write-Output "skill -> $dest"
  }
}

Write-Output "seeded $Wf (plan, lock, prompts, artifacts and qa left untouched)"
