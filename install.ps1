<#
.SYNOPSIS
  Noir & Blanco Universal AI Skills Installer for Windows (PowerShell).
  Reads presets from skills.manifest.json, supports combinable presets, safe backups, DryRun, List, and Uninstall.
.EXAMPLE
  .\install.ps1
  .\install.ps1 -Preset shopify,seo -Target claude
  .\install.ps1 -Preset all -Target all -DryRun
#>

param(
  [ValidateSet("essential", "all", "shopify", "design", "motion", "seo", "marketing", "dev", "security")]
  [string[]]$Preset = @("essential"),

  [ValidateSet("agents", "claude", "codex", "cursor", "antigravity", "opencode", "all")]
  [string]$Target = "agents",

  [string]$CustomPath = "",
  [switch]$Symlink,
  [switch]$DryRun,
  [switch]$List,
  [switch]$Uninstall,
  [switch]$NoBackup
)

$ErrorActionPreference = "Stop"
$SourceDir = Join-Path $PSScriptRoot "skills"
$ManifestPath = Join-Path $PSScriptRoot "skills.manifest.json"
$Manifest = Get-Content $ManifestPath -Raw | ConvertFrom-Json

if ($List) {
  $ess = $Manifest.skills.PSObject.Properties | Where-Object { $_.Value.tier -eq "essential" } | ForEach-Object { $_.Name }
  Write-Host "essential ($($ess.Count)): $($ess -join ', ')`n"
  foreach ($prop in $Manifest.presets.PSObject.Properties) {
    Write-Host "$($prop.Name) ($($prop.Value.Count)): $($prop.Value -join ', ')`n"
  }
  exit 0
}

$SelectedSet = New-Object System.Collections.Generic.HashSet[string]
$SelectedSkills = @()
foreach ($p in $Preset) {
  $items = switch ($p) {
    "all"       { $Manifest.skills.PSObject.Properties.Name | Sort-Object }
    "essential" { ($Manifest.skills.PSObject.Properties | Where-Object { $_.Value.tier -eq "essential" } | ForEach-Object { $_.Name }) | Sort-Object }
    default     { $Manifest.presets.$p }
  }
  foreach ($s in $items) {
    if ($SelectedSet.Add($s)) { $SelectedSkills += $s }
  }
}

$HomeDir = $env:USERPROFILE
$TargetDirs = if ($CustomPath -ne "") {
  @($CustomPath)
} else {
  switch ($Target) {
    "agents"      { @(Join-Path $HomeDir ".agents\skills") }
    "claude"      { @(Join-Path $HomeDir ".claude\skills") }
    "codex"       { @(Join-Path $HomeDir ".codex\skills") }
    "cursor"      { @(Join-Path $HomeDir ".cursor\skills") }
    "antigravity" { @(Join-Path $HomeDir ".gemini\config\skills") }
    "opencode"    { @(Join-Path $HomeDir ".config\opencode\skills") }
    "all"         {
      @(
        (Join-Path $HomeDir ".agents\skills"),
        (Join-Path $HomeDir ".claude\skills"),
        (Join-Path $HomeDir ".codex\skills"),
        (Join-Path $HomeDir ".cursor\skills"),
        (Join-Path $HomeDir ".gemini\config\skills"),
        (Join-Path $HomeDir ".config\opencode\skills")
      )
    }
  }
}

$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

foreach ($dir in $TargetDirs) {
  if (-not $DryRun) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  $installed = 0; $backedUp = 0; $removed = 0

  foreach ($skill in $SelectedSkills) {
    $src = Join-Path $SourceDir $skill
    $dest = Join-Path $dir $skill

    if ($Uninstall) {
      if (Test-Path $dest) {
        if ($DryRun) { Write-Host "  [dry-run] would remove $dest" }
        else { Remove-Item -Recurse -Force $dest }
        $removed++
      }
      continue
    }

    if (-not (Test-Path $src)) { Write-Warning "Skipping missing skill: $skill"; continue }

    if (Test-Path $dest) {
      $item = Get-Item $dest -Force
      if (-not $NoBackup -and -not ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        $backupRoot = Join-Path $dir ".backups"
        $backupDest = Join-Path $backupRoot "$skill-$Timestamp"
        if ($DryRun) { Write-Host "  [dry-run] would backup $dest -> $backupDest" }
        else {
          New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null
          Move-Item -Path $dest -Destination $backupDest
        }
        $backedUp++
      } elseif (-not $DryRun) {
        Remove-Item -Recurse -Force $dest
      }
    }

    if ($DryRun) {
      Write-Host "  [dry-run] would install $skill -> $dest"
    } else {
      if ($Symlink) { New-Item -ItemType SymbolicLink -Path $dest -Target $src | Out-Null }
      else { Copy-Item -Recurse -Force $src $dest }
    }
    $installed++
  }

  if ($Uninstall) {
    Write-Host "✓ Uninstalled $removed skills from $dir (DryRun: $DryRun)" -ForegroundColor Yellow
  } else {
    $modeLabel = if ($Symlink) { "symlink" } else { "copy" }
    Write-Host "✓ Installed $installed skills ($backedUp backed up) [presets: $($Preset -join ','), mode: $modeLabel, DryRun: $DryRun] -> $dir" -ForegroundColor Green
  }
}

Write-Host "`nDone! Restart your AI coding tool (or start a new session) to load changes."
