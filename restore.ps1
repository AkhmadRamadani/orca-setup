# Restore bot SOUL/MEMORY/memory/skills from this repo into ~/.orca/bots on this laptop.
# Create each bot in Orca UI first (same name), then run:  & .\restore.ps1
# Existing SOUL.md / MEMORY.md are backed up as *.bak. bot.json, AGENTS.md and CLAUDE.md are never touched.
param([string[]]$Only)

$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "bots"
$dstRoot = Join-Path $env:USERPROFILE ".orca\bots"

foreach ($dir in Get-ChildItem $src -Directory) {
    $name = $dir.Name
    if ($Only -and $name -notin $Only) { continue }
    $dst = Join-Path $dstRoot $name
    if (-not (Test-Path $dst)) {
        Write-Host "[SKIP] $name - create this bot in Orca UI first (folder $dst not found)" -ForegroundColor Yellow
        continue
    }
    foreach ($f in "SOUL.md", "MEMORY.md") {
        $s = Join-Path $dir.FullName $f
        if (Test-Path $s) {
            $d = Join-Path $dst $f
            if (Test-Path $d) { Copy-Item $d "$d.bak" -Force }
            Copy-Item $s $d -Force
        }
    }
    foreach ($sub in "memory", "skills", "vendor", "import") {
        $s = Join-Path $dir.FullName $sub
        if (Test-Path $s) { Copy-Item $s $dst -Recurse -Force }
    }
    Write-Host "[OK]   $name" -ForegroundColor Green
}
Write-Host "`nNext: run .\setup-automations.ps1 on ONE laptop only (so the daily report is not sent twice)." -ForegroundColor Cyan
