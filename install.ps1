# Install the skill for Claude Code and Cursor (user level).
# Usage: powershell -ExecutionPolicy Bypass -File install.ps1 [-Only claude|cursor|agents]
# Targets: ~/.claude/skills, ~/.cursor/skills, and ~/.agents/skills when ~/.agents exists.
[CmdletBinding()]
param([ValidateSet("", "claude", "cursor", "agents")][string]$Only = "")
$ErrorActionPreference = "Stop"
$Name = "chained-agent-workflow"
$Src = Join-Path $PSScriptRoot "contents"
if (-not (Test-Path (Join-Path $Src "SKILL.md"))) { throw "contents/SKILL.md missing" }

function Install-To([string]$Root) {
  $target = Join-Path $Root $Name
  New-Item -ItemType Directory -Force -Path $Root | Out-Null
  if (Test-Path $target) { Remove-Item -Recurse -Force $target }
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Copy-Item -Recurse -Force (Join-Path $Src "*") $target
  if (-not (Test-Path (Join-Path $target "SKILL.md"))) { throw "install to $target failed" }
  Write-Output "installed -> $target"
}
function Test-Want([string]$k) { return ($Only -eq "" -or $Only -eq $k) }

if (Test-Want "claude") { Install-To (Join-Path $HOME ".claude/skills") }
if (Test-Want "cursor") { Install-To (Join-Path $HOME ".cursor/skills") }
if ((Test-Want "agents") -and (($Only -ne "") -or (Test-Path (Join-Path $HOME ".agents")))) {
  Install-To (Join-Path $HOME ".agents/skills")
}
Write-Output "Open a new agent chat and run /$Name."
