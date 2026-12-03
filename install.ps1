<#
.SYNOPSIS
  Noir & Blanco Universal AI Skills Installer for Windows (PowerShell).
.EXAMPLE
  .\install.ps1 -Target all
  .\install.ps1 -Target claude -Preset shopify
  .\install.ps1 -CustomPath .\.agents\skills -Preset design
#>

param(
  [ValidateSet("all", "shopify", "design", "motion", "seo", "marketing", "dev", "clone", "security")]
  [string]$Preset = "all",

  [ValidateSet("antigravity", "claude", "codex", "cursor", "opencode", "agents", "all")]
  [string]$Target = "antigravity",

  [string]$CustomPath = "",
  [switch]$Symlink
)

$ErrorActionPreference = "Stop"
$SourceDir = Join-Path $PSScriptRoot "skills"

$ShopifySkills = @(
  "shopify", "shopify-liquid-themes", "liquid-theme-standards", "liquid-theme-a11y",
  "shopify-theme-optimization", "shopify-liquid", "shopify-use-shopify-cli"
)

$DesignSkills = @(
  "hallmark", "ui-ux-pro-max", "frontend-design", "design-taste-frontend",
  "landing-page-design", "responsive-design", "animate-ui", "vercel-react-view-transitions"
)

$MotionSkills = @(
  "cinematic-gsap-lenis-motion-system", "scroll-experience", "threejs-skills", "threejs-react-three-fiber",
  "gsap-core", "gsap-scrolltrigger", "gsap-timeline", "gsap-plugins", "gsap-utils",
  "gsap-frameworks", "gsap-react", "gsap-performance"
)

$SeoSkills = @("seo-audit", "ai-seo", "programmatic-seo", "schema", "structured-data-audit")

$MarketingSkills = @(
  "ads", "ad-creative", "cro", "ab-testing", "analytics", "attribution", "conversion-tracking",
  "copywriting", "copy-editing", "emails", "react-email", "sms", "popups", "reverse-engineer-marketing"
)

$DevSkills = @(
  "find-skills", "gstack", "brainstorming", "writing-plans", "executing-plans", "systematic-debugging",
  "test-driven-development", "browser-qa", "playwriter", "web-perf", "verification-before-completion",
  "vercel-react-best-practices", "vercel-composition-patterns", "supabase", "ai-sdk",
  "requesting-code-review", "receiving-code-review", "github"
)

$CloneSkills = @(
  "reverse-engineer-anything", "reverse-engineer-marketing",
  "replica-recon", "replica-architect", "replica-brand", "replica-design",
  "replica-build", "replica-backend", "replica-diff", "replica-test",
  "replica-deploy", "replica-launch", "replica-entrepreneur"
)

$SecuritySkills = @(
  "testing-api-security-with-owasp-top-10",
  "testing-api-authentication-weaknesses",
  "testing-api-for-broken-object-level-authorization",
  "testing-for-broken-access-control",
  "testing-for-xss-vulnerabilities",
  "testing-cors-misconfiguration",
  "testing-oauth2-implementation-flaws",
  "testing-jwt-token-security",
  "testing-for-sensitive-data-exposure",
  "implementing-secrets-scanning-in-ci-cd",
  "securing-github-actions-workflows",
  "performing-security-headers-audit",
  "securing-serverless-functions",
  "implementing-api-rate-limiting-and-throttling"
)

$SelectedSkills = switch ($Preset) {
  "all"       { Get-ChildItem -Path $SourceDir -Directory | Select-Object -ExpandProperty Name }
  "shopify"   { $ShopifySkills + @("gstack", "systematic-debugging", "verification-before-completion", "github") }
  "design"    { $DesignSkills + $MotionSkills }
  "motion"    { $MotionSkills }
  "seo"       { $SeoSkills }
  "marketing" { $MarketingSkills + $SeoSkills }
  "dev"       { $DevSkills }
  "clone"     { $CloneSkills }
  "security"  { $SecuritySkills }
}

$HomeDir = $env:USERPROFILE
$TargetDirs = if ($CustomPath -ne "") {
  @($CustomPath)
} else {
  switch ($Target) {
    "antigravity" { @(Join-Path $HomeDir ".gemini\config\skills") }
    "claude"      { @(Join-Path $HomeDir ".claude\skills") }
    "codex"       { @(Join-Path $HomeDir ".codex\skills") }
    "cursor"      { @(Join-Path $HomeDir ".cursor\skills") }
    "opencode"    { @(Join-Path $HomeDir ".config\opencode\skills") }
    "agents"      { @(Join-Path $HomeDir ".agents\skills") }
    "all"         {
      @(
        (Join-Path $HomeDir ".gemini\config\skills"),
        (Join-Path $HomeDir ".claude\skills"),
        (Join-Path $HomeDir ".codex\skills"),
        (Join-Path $HomeDir ".cursor\skills"),
        (Join-Path $HomeDir ".config\opencode\skills"),
        (Join-Path $HomeDir ".agents\skills")
      )
    }
  }
}

foreach ($dir in $TargetDirs) {
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $count = 0
  foreach ($skill in $SelectedSkills) {
    $src = Join-Path $SourceDir $skill
    if (-not (Test-Path $src)) {
      Write-Warning "Skipping missing skill: $skill"
      continue
    }
    $dest = Join-Path $dir $skill
    if (Test-Path $dest) {
      Remove-Item -Recurse -Force $dest
    }
    if ($Symlink) {
      New-Item -ItemType SymbolicLink -Path $dest -Target $src | Out-Null
    } else {
      Copy-Item -Recurse -Force $src $dest
    }
    $count++
  }
  $modeLabel = if ($Symlink) { "symlink" } else { "copy" }
  Write-Host "✓ Installed $count skills (preset: $Preset, mode: $modeLabel) -> $dir" -ForegroundColor Green
}

Write-Host ""
Write-Host "Done! Restart your AI coding tool (or start a new session) to load the skills."
