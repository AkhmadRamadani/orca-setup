# Recreate the bot automations. Run on ONE laptop only.
# Needs the "Daily Report" bot created and restore.ps1 already run (its prompt lives in daily-report/memory/daily-report-prompt.md).
param([switch]$WithWorkspaceCleanup)

orca automations create --bot "Daily Report" --name "Daily report" `
  --trigger "FREQ=WEEKLY;BYDAY=MO,TU,WE,TH,FR;BYHOUR=8;BYMINUTE=30" --timezone Asia/Jakarta `
  --runs-in new --results-to chat --model gpt-6-sol `
  --prompt "Buat laporan harian GitLab: baca dan ikuti persis instruksi di memory/daily-report-prompt.md (di folder bot ini). Semua akses READ-ONLY."

if ($WithWorkspaceCleanup) {
  orca automations create --bot "Workspace cleanup" --name "Workspace cleanup: Workspaces ready to remove" `
    --trigger "0 16 * * 5" --timezone Asia/Jakarta --runs-in new --results-to chat --disabled `
    --prompt "List my owner's workspaces that look done or abandoned, using the workspace-hygiene skill, with anything uncommitted or unpushed. Remove nothing until my owner picks."
}

orca automations list
