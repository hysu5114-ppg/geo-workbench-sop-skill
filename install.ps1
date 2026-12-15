<#
.SYNOPSIS
  One-click cross-platform installer for geo-workbench-sop-skill (Windows PowerShell).
#>
$ErrorActionPreference = "Stop"
$SkillName = "geo-workbench-sop-skill"
$SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path

$Targets = @(
    @{ Name = "Universal (.agents)"; Path = Join-Path $env:USERPROFILE ".agents\skills\$SkillName"; Check = $true },
    @{ Name = "OpenAI Codex";        Path = Join-Path $env:USERPROFILE ".codex\skills\$SkillName";  Check = (Test-Path (Join-Path $env:USERPROFILE ".codex")) },
    @{ Name = "Antigravity / Gemini";Path = Join-Path $env:USERPROFILE ".gemini\config\skills\$SkillName"; Check = (Test-Path (Join-Path $env:USERPROFILE ".gemini")) },
    @{ Name = "Claude Code";         Path = Join-Path $env:USERPROFILE ".claude\skills\$SkillName"; Check = (Test-Path (Join-Path $env:USERPROFILE ".claude")) },
    @{ Name = "GitHub Copilot";      Path = Join-Path $env:USERPROFILE ".copilot\skills\$SkillName"; Check = (Test-Path (Join-Path $env:USERPROFILE ".copilot")) }
)

$installed = 0
foreach ($t in $Targets) {
    if ($t.Check) {
        $parent = Split-Path -Parent $t.Path
        New-Item -ItemType Directory -Force -Path $parent | Out-Null
        if (Test-Path -LiteralPath $t.Path) { Write-Host "[SKIP] $($t.Path) exists"; continue }
        New-Item -ItemType Directory -Path $t.Path | Out-Null
        foreach ($item in "SKILL.md","AGENTS.md","README.md","discovery.json","references","assets","evals","VERIFICATION.md","LICENSE") {
            Copy-Item -Recurse -LiteralPath (Join-Path $SourceDir $item) -Destination $t.Path
        }
        Write-Host "[OK] Installed to $($t.Name): $($t.Path)" -ForegroundColor Green
        $installed++
    }
}

Write-Host ""
Write-Host "Done! Installed $SkillName to $installed platform location(s)." -ForegroundColor Cyan
Write-Host "Invoke in your AI platform with: /$SkillName" -ForegroundColor Yellow
