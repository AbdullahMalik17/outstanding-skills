#Requires -Version 5.1
<#
.SYNOPSIS
  Synchronizes all canonical skills from C:\Users\HP\.agents\skills across all installed
  AI coding agents on this machine using Windows Directory Junctions.
#>

$ErrorActionPreference = "Stop"
$CanonicalRoot = "C:\Users\HP\.agents\skills"
$BackupRoot    = "C:\Users\HP\.agents\pre-sync-backups"

if (-not (Test-Path $CanonicalRoot)) {
    throw "Canonical skills root not found: $CanonicalRoot"
}

New-Item -ItemType Directory -Path $BackupRoot -Force | Out-Null

# Get all active canonical skill directories
$Skills = Get-ChildItem -Path $CanonicalRoot -Directory | Where-Object {
    Test-Path (Join-Path $_.FullName "SKILL.md")
}

Write-Host "Found $($Skills.Count) canonical skills in $CanonicalRoot" -ForegroundColor Cyan

# Helper to link all canonical skills into a target skills directory
function Sync-SkillDirectory {
    param(
        [Parameter(Mandatory=$true)][string]$AgentName,
        [Parameter(Mandatory=$true)][string]$TargetSkillsDir
    )

    if (-not (Test-Path $TargetSkillsDir)) {
        New-Item -ItemType Directory -Path $TargetSkillsDir -Force | Out-Null
    }

    $linkedCount = 0
    foreach ($skill in $Skills) {
        $destPath = Join-Path $TargetSkillsDir $skill.Name

        if (Test-Path $destPath) {
            $item = Get-Item -Path $destPath -Force
            if ($item.LinkType -eq "Junction" -or $item.LinkType -eq "SymbolicLink") {
                # Remove existing junction/symlink cleanly without touching target files
                cmd /c "rmdir `"$destPath`"" | Out-Null
            } else {
                # Real directory exists: back it up once if not backed up yet, then remove
                $safeAgent = ($AgentName -replace '[^a-zA-Z0-9_-]', '_')
                $backupDest = Join-Path $BackupRoot "$safeAgent-$($skill.Name)"
                if (-not (Test-Path $backupDest)) {
                    Copy-Item -Path $destPath -Destination $backupDest -Recurse -Force
                }
                Remove-Item -Path $destPath -Recurse -Force
            }
        }

        New-Item -ItemType Junction -Path $destPath -Target $skill.FullName | Out-Null
        $linkedCount++
    }

    return [PSCustomObject]@{
        Agent       = $AgentName
        TargetDir   = $TargetSkillsDir
        LinkedCount = $linkedCount
    }
}

$Results = @()

# 1. Google Gemini / Antigravity
$Results += Sync-SkillDirectory -AgentName "Gemini / Antigravity" -TargetSkillsDir "C:\Users\HP\.gemini\config\skills"

# 2. Claude Code
$Results += Sync-SkillDirectory -AgentName "Claude Code" -TargetSkillsDir "C:\Users\HP\.claude\skills"

# 3. OpenAI Codex (Desktop & CLI)
$Results += Sync-SkillDirectory -AgentName "OpenAI Codex" -TargetSkillsDir "C:\Users\HP\.codex\skills"

# 4. Cursor IDE (User Skills — leaves skills-cursor untouched)
$Results += Sync-SkillDirectory -AgentName "Cursor IDE" -TargetSkillsDir "C:\Users\HP\.cursor\skills"

# 5. GitHub Copilot (App & Installed Plugin)
$Results += Sync-SkillDirectory -AgentName "GitHub Copilot" -TargetSkillsDir "C:\Users\HP\.copilot\skills"
$CopilotPluginDir = "C:\Users\HP\.copilot\installed-plugins\universal-skills"
New-Item -ItemType Directory -Path "$CopilotPluginDir\.plugin" -Force | Out-Null
@{
    name        = "Universal Pro Skills"
    version     = "1.0.0"
    description = "25 high-craft engineering, UI/UX, design, SEO, research, and workflow skills"
} | ConvertTo-Json -Depth 4 | Set-Content -Path "$CopilotPluginDir\.plugin\plugin.json" -Encoding UTF8
$Results += Sync-SkillDirectory -AgentName "GitHub Copilot Plugin" -TargetSkillsDir "$CopilotPluginDir\skills"

# 6. GitHub Copilot CLI
$Results += Sync-SkillDirectory -AgentName "GitHub Copilot CLI" -TargetSkillsDir "C:\Users\HP\.github-copilot-cli\skills"

# 7. Qoder IDE (Direct skills + Registered Qoder User Plugin)
$Results += Sync-SkillDirectory -AgentName "Qoder Direct" -TargetSkillsDir "C:\Users\HP\.qoder\skills"
$QoderPluginRoot = "C:\Users\HP\.qoder\plugins\cache\user\UniversalSkills\1.0.0"
New-Item -ItemType Directory -Path "$QoderPluginRoot\.qoder-plugin" -Force | Out-Null
@{
    name        = "UniversalSkills"
    displayName = "Universal Pro Skills"
    version     = "1.0.0"
    description = "25 high-craft engineering, UI/UX, design, SEO, research, and workflow skills."
    author      = @{ name = "Malik" }
    skills      = "./skills/"
} | ConvertTo-Json -Depth 5 | Set-Content -Path "$QoderPluginRoot\.qoder-plugin\plugin.json" -Encoding UTF8
$Results += Sync-SkillDirectory -AgentName "Qoder Plugin Bundle" -TargetSkillsDir "$QoderPluginRoot\skills"

# Register UniversalSkills@user in Qoder's installed_plugins_v2.json and settings.json
$QoderInstalledJsonPath = "C:\Users\HP\.qoder\plugins\installed_plugins_v2.json"
if (Test-Path $QoderInstalledJsonPath) {
    $qoderInstalled = Get-Content $QoderInstalledJsonPath -Raw | ConvertFrom-Json
    $entry = @(
        [PSCustomObject]@{
            scope       = "user"
            installPath = $QoderPluginRoot
            version     = "1.0.0"
            installedAt = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
            lastUpdated = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
            marketId    = "UniversalSkills"
            displayName = "Universal Pro Skills"
        }
    )
    $qoderInstalled.plugins | Add-Member -NotePropertyName "UniversalSkills@user" -NotePropertyValue $entry -Force
    $qoderInstalled | ConvertTo-Json -Depth 10 | Set-Content -Path $QoderInstalledJsonPath -Encoding UTF8
}

$QoderSettingsPath = "C:\Users\HP\.qoder\settings.json"
if (Test-Path $QoderSettingsPath) {
    $qoderSettings = Get-Content $QoderSettingsPath -Raw | ConvertFrom-Json
    if (-not $qoderSettings.enabledPlugins) {
        $qoderSettings | Add-Member -NotePropertyName "enabledPlugins" -NotePropertyValue ([PSCustomObject]@{}) -Force
    }
    $qoderSettings.enabledPlugins | Add-Member -NotePropertyName "UniversalSkills@user" -NotePropertyValue $true -Force
    $qoderSettings | ConvertTo-Json -Depth 10 | Set-Content -Path $QoderSettingsPath -Encoding UTF8
}

# 8. OpenClaw
$Results += Sync-SkillDirectory -AgentName "OpenClaw" -TargetSkillsDir "C:\Users\HP\.openclaw\skills"

# 9. Qwen Code
$Results += Sync-SkillDirectory -AgentName "Qwen Code" -TargetSkillsDir "C:\Users\HP\.qwen\skills"

# 10. QMind Agent
if (Test-Path "C:\Users\HP\.qmind\agent") {
    $Results += Sync-SkillDirectory -AgentName "QMind Agent" -TargetSkillsDir "C:\Users\HP\.qmind\agent\skills"
}

# 11. VS Code Synced Agent Host Plugins (Copilot CLI, Claude, Codex inside VS Code)
if (Test-Path "C:\Users\HP\.vscode\agent-plugins") {
    $vsHostDirs = Get-ChildItem "C:\Users\HP\.vscode\agent-plugins" -Directory -Recurse -Depth 2 | Where-Object {
        $_.Name -eq "skills"
    }
    foreach ($vsSkillDir in $vsHostDirs) {
        $hostLabel = $vsSkillDir.Parent.Parent.Name -replace 'vscode-synced-customization-agent-host-', 'VSCode Host: '
        $Results += Sync-SkillDirectory -AgentName "$hostLabel ($($vsSkillDir.Parent.Name))" -TargetSkillsDir $vsSkillDir.FullName
    }
}

Write-Host "`n=== Multi-Agent Skill Sync Summary ===" -ForegroundColor Green
$Results | Format-Table -AutoSize
