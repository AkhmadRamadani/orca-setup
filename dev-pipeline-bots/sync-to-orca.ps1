param(
    [switch]$CleanOrphans
)

$ErrorActionPreference = "Stop"

$sourceRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$orcaBotsRoot = Join-Path $env:USERPROFILE ".orca\bots"

$bots = @("head-of-tech", "worker", "tester", "mr-handler")

Write-Host "Syncing SOUL.md files to $orcaBotsRoot ..." -ForegroundColor Cyan

foreach ($bot in $bots) {
    $srcSoul = Join-Path $sourceRoot "$bot\SOUL.md"
    $dstDir = Join-Path $orcaBotsRoot $bot
    $dstSoul = Join-Path $dstDir "SOUL.md"

    if (-not (Test-Path $dstDir)) {
        Write-Host "  [SKIP] $bot — folder not found in ~/.orca/bots/. Create the bot in Orca UI first." -ForegroundColor Yellow
        continue
    }

    if (Test-Path $dstSoul) {
        Copy-Item -Path $dstSoul -Destination "$dstSoul.bak" -Force
    }

    Copy-Item -Path $srcSoul -Destination $dstSoul -Force
    Write-Host "  [OK]   $bot -> $dstSoul (backup saved to SOUL.md.bak)" -ForegroundColor Green
}

if ($CleanOrphans) {
    $orphans = @("daily-standup-notes", "security-check")
    Write-Host "`nCleaning orphaned bot folders..." -ForegroundColor Cyan
    foreach ($orphan in $orphans) {
        $orphanPath = Join-Path $orcaBotsRoot $orphan
        if (Test-Path $orphanPath) {
            Remove-Item -Path $orphanPath -Recurse -Force
            Write-Host "  [REMOVED] $orphanPath" -ForegroundColor Green
        } else {
            Write-Host "  [NONE]    $orphanPath (already gone)" -ForegroundColor DarkGray
        }
    }
}

Write-Host "`nDone." -ForegroundColor Cyan
