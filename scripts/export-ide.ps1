<#
.SYNOPSIS
    Exporta y sincroniza la configuración multi-agente de Archie (Agentes + Skills afirmativas)
    hacia Antigravity IDE, OpenCode, Claude Code, Cursor, VS Code (GitHub Copilot), Roo Code y Codex.
.EXAMPLE
    .\scripts\export-ide.ps1 -Ide all
    .\scripts\export-ide.ps1 -TargetDir "C:\Proyectos\mi-infra-terraform" -Ide opencode
#>
param(
    [string]$TargetDir = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path,
    [ValidateSet("all", "antigravity", "opencode", "claude", "cursor", "vscode", "roo", "codex")]
    [string]$Ide = "all"
)

$ErrorActionPreference = "Stop"
$SourceRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$TargetRoot = [System.IO.Path]::GetFullPath($TargetDir)

if (-not (Test-Path $TargetRoot)) {
    New-Item -ItemType Directory -Path $TargetRoot -Force | Out-Null
}

function Sync-DirectoryContent([string]$Src, [string]$Dst) {
    if ($Src -eq $Dst) { return }
    New-Item -ItemType Directory -Path $Dst -Force | Out-Null
    Copy-Item -Path (Join-Path $Src "*") -Destination $Dst -Recurse -Force
}

function Sync-FileIfExternal([string]$SrcFile, [string]$DstFile) {
    if ($SrcFile -eq $DstFile) { return }
    $parent = Split-Path -Parent $DstFile
    if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    Copy-Item -Path $SrcFile -Destination $DstFile -Force
}

# 1. Base canónica (AGENTS.md, docs/, agents/, skills/)
Sync-FileIfExternal (Join-Path $SourceRoot "AGENTS.md") (Join-Path $TargetRoot "AGENTS.md")
Sync-DirectoryContent (Join-Path $SourceRoot "agents") (Join-Path $TargetRoot "agents")
Sync-DirectoryContent (Join-Path $SourceRoot "skills") (Join-Path $TargetRoot "skills")
$TargetDocsDir = Join-Path $TargetRoot "docs"
if (-not (Test-Path $TargetDocsDir)) {
    New-Item -ItemType Directory -Path $TargetDocsDir -Force | Out-Null
}
$TargetDocsReadme = Join-Path $TargetDocsDir "README.md"
if (-not (Test-Path $TargetDocsReadme)) {
    Copy-Item -Path (Join-Path $SourceRoot "docs\README.md") -Destination $TargetDocsReadme -Force
}

$ActiveSkills = Get-ChildItem -Path (Join-Path $SourceRoot "skills") -Directory | Where-Object { $_.Name -ne "_template" }

# 2. Antigravity IDE / Antigravity 2.0
if ($Ide -in @("all", "antigravity")) {
    Sync-DirectoryContent (Join-Path $SourceRoot ".agents") (Join-Path $TargetRoot ".agents")
    Write-Host "[OK] Antigravity IDE configurado en $(Join-Path $TargetRoot '.agents')"
}

# 3. Claude Code (.claude/agents + .claude/skills + CLAUDE.md)
if ($Ide -in @("all", "claude")) {
    Sync-FileIfExternal (Join-Path $SourceRoot "CLAUDE.md") (Join-Path $TargetRoot "CLAUDE.md")
    Sync-DirectoryContent (Join-Path $SourceRoot ".claude\agents") (Join-Path $TargetRoot ".claude\agents")
    $ClaudeSkillsDir = Join-Path $TargetRoot ".claude\skills"
    if (Test-Path $ClaudeSkillsDir) { Remove-Item -Path $ClaudeSkillsDir -Recurse -Force }
    New-Item -ItemType Directory -Path $ClaudeSkillsDir -Force | Out-Null
    foreach ($skill in $ActiveSkills) {
        Copy-Item -Path $skill.FullName -Destination (Join-Path $ClaudeSkillsDir $skill.Name) -Recurse -Force
    }
    Write-Host "[OK] Claude Code configurado en $(Join-Path $TargetRoot '.claude') ($($ActiveSkills.Count) skills sincronizadas)"
}

# 4. Cursor IDE (.cursor/rules)
if ($Ide -in @("all", "cursor")) {
    Sync-DirectoryContent (Join-Path $SourceRoot ".cursor\rules") (Join-Path $TargetRoot ".cursor\rules")
    Write-Host "[OK] Cursor IDE configurado en $(Join-Path $TargetRoot '.cursor\rules')"
}

# 5. VS Code / GitHub Copilot (.github/copilot-instructions.md + .github/agents)
if ($Ide -in @("all", "vscode")) {
    Sync-DirectoryContent (Join-Path $SourceRoot ".github") (Join-Path $TargetRoot ".github")
    Write-Host "[OK] VS Code / GitHub Copilot configurado en $(Join-Path $TargetRoot '.github')"
}

# 6. Roo Code / Cline (.roomodes)
if ($Ide -in @("all", "roo")) {
    Sync-FileIfExternal (Join-Path $SourceRoot ".roomodes") (Join-Path $TargetRoot ".roomodes")
    Write-Host "[OK] Roo Code / Cline configurado en $(Join-Path $TargetRoot '.roomodes')"
}

# 7. OpenAI Codex (.codex/config.toml + .codex/skills)
if ($Ide -in @("all", "codex")) {
    Sync-FileIfExternal (Join-Path $SourceRoot ".codex\config.toml") (Join-Path $TargetRoot ".codex\config.toml")
    $CodexSkillsDir = Join-Path $TargetRoot ".codex\skills"
    if (Test-Path $CodexSkillsDir) { Remove-Item -Path $CodexSkillsDir -Recurse -Force }
    New-Item -ItemType Directory -Path $CodexSkillsDir -Force | Out-Null
    foreach ($skill in $ActiveSkills) {
        Copy-Item -Path $skill.FullName -Destination (Join-Path $CodexSkillsDir $skill.Name) -Recurse -Force
    }
    Write-Host "[OK] OpenAI Codex configurado en $(Join-Path $TargetRoot '.codex') ($($ActiveSkills.Count) skills sincronizadas)"
}

# 8. OpenCode Orchestrator (opencode.json + .opencode/agents + .opencode/skills)
if ($Ide -in @("all", "opencode")) {
    Sync-FileIfExternal (Join-Path $SourceRoot "opencode.json") (Join-Path $TargetRoot "opencode.json")
    $OpenCodeLegacyAgentDir = Join-Path $TargetRoot ".opencode\agent"
    if (($SourceRoot -ne $TargetRoot) -and (Test-Path $OpenCodeLegacyAgentDir)) {
        Remove-Item -Path $OpenCodeLegacyAgentDir -Recurse -Force
    }
    $OpenCodeAgentsDst = Join-Path $TargetRoot ".opencode\agents"
    if ($SourceRoot -ne $TargetRoot) {
        if (Test-Path $OpenCodeAgentsDst) { Remove-Item -Path $OpenCodeAgentsDst -Recurse -Force }
        New-Item -ItemType Directory -Path $OpenCodeAgentsDst -Force | Out-Null
        Copy-Item -Path (Join-Path $SourceRoot ".opencode\agents\*.md") -Destination $OpenCodeAgentsDst -Force
    }
    $OpenCodeSkillsDir = Join-Path $TargetRoot ".opencode\skills"
    if (Test-Path $OpenCodeSkillsDir) { Remove-Item -Path $OpenCodeSkillsDir -Recurse -Force }
    New-Item -ItemType Directory -Path $OpenCodeSkillsDir -Force | Out-Null
    foreach ($skill in $ActiveSkills) {
        Copy-Item -Path $skill.FullName -Destination (Join-Path $OpenCodeSkillsDir $skill.Name) -Recurse -Force
    }
    $AgentNames = (Get-ChildItem -Path $OpenCodeAgentsDst -Filter "*.md").BaseName -join ", "
    Write-Host "[OK] OpenCode configurado en $(Join-Path $TargetRoot '.opencode') (agentes: $AgentNames | $($ActiveSkills.Count) skills sincronizadas)"
}
