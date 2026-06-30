# Sync hook scripts from xpp-fno plugin into this template.
param(
    [string]$PluginRoot = (Join-Path (Split-Path -Parent $PSScriptRoot) '..\d365-fno-cursor-plugin')
)

$ErrorActionPreference = 'Stop'
$TemplateRoot = Split-Path -Parent $PSScriptRoot
$PluginRoot = (Resolve-Path $PluginRoot).Path

$sourceHooks = Join-Path $PluginRoot 'hooks'
$targetHooks = Join-Path $TemplateRoot '.cursor\hooks'

if (-not (Test-Path $sourceHooks)) {
    throw "Plugin hooks folder not found: $sourceHooks"
}

$files = @(
    'xpp-fno-session-start.ps1',
    'xpp-fno-pre-write.ps1',
    'xpp-fno-post-write.ps1',
    'xpp-fno-subagent-stop.ps1',
    'lib\xpp-fno-common.ps1'
)

foreach ($rel in $files) {
    $src = Join-Path $sourceHooks $rel
    $dst = Join-Path $targetHooks $rel
    if (-not (Test-Path $src)) {
        throw "Missing source file: $src"
    }
    $dstDir = Split-Path -Parent $dst
    if (-not (Test-Path $dstDir)) {
        New-Item -ItemType Directory -Path $dstDir -Force | Out-Null
    }
    Copy-Item -Force $src $dst
    Write-Host "Copied $rel"
}

Write-Host "Done. Template hooks synced from $PluginRoot"
