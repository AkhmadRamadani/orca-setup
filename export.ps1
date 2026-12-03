# Refresh this repo from the bots on the current laptop, then commit and push yourself.
$ErrorActionPreference = "Stop"
$botsRoot = Join-Path $env:USERPROFILE ".orca\bots"
$dstRoot = Join-Path $PSScriptRoot "bots"

foreach ($dir in Get-ChildItem $dstRoot -Directory) {
    $src = Join-Path $botsRoot $dir.Name
    if (-not (Test-Path $src)) { Write-Host "[SKIP] $($dir.Name) not on this laptop" -ForegroundColor Yellow; continue }
    foreach ($f in "SOUL.md", "MEMORY.md") { $s = Join-Path $src $f; if (Test-Path $s) { Copy-Item $s $dir.FullName -Force } }
    foreach ($sub in "memory", "skills", "vendor", "import") { $s = Join-Path $src $sub; if (Test-Path $s) { Copy-Item $s $dir.FullName -Recurse -Force } }
    Write-Host "[OK]   $($dir.Name)" -ForegroundColor Green
}
Write-Host "`nNow: git add -A; git commit -m 'Update bots'; git push" -ForegroundColor Cyan
