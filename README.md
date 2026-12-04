# orca-setup

My Orca bots, so I can set them up the same way on another laptop. Keep this repo **private**: memories mention internal GitLab hosts, people and project details.

## What's here

| Path | What |
|---|---|
| `bots/<bot>/` | `SOUL.md`, `MEMORY.md`, `memory/`, `skills/` (and `vendor/`, `import/` where a bot has them) |
| `dev-pipeline-bots/` | Source configs for the Leader → Worker → Tester → MR Handler pipeline (Leader = `head-of-tech/SOUL.md`, with "Head of Tech/HOT" renamed to Leader) |
| `automations/automations.json` | Current automations (schedule, agent, prompt) |
| `automations/old-daily-meeting-automation.json` | The original standalone daily meeting automation (reference only) |
| `restore.ps1` | Copy bots from this repo into `~/.orca/bots` |
| `setup-automations.ps1` | Recreate the automations (one laptop only) |
| `export.ps1` | Refresh this repo from the current laptop |

Not included on purpose: `bot.json`, `AGENTS.md`, `CLAUDE.md` (Orca writes these with per-laptop IDs), `*.bak`, Leader's scratch files, MR Fixer (retired), and any logins.

## Bots

| Bot | Agent | Role |
|---|---|---|
| Bot Maker | claude | Organizes and creates bots |
| Leader | claude | Grills the spec, writes the plan, hands off to Worker |
| Worker | cursor (Auto / cheapest model) | Implements only Leader's plan, hands off to Tester |
| Tester | antigravity | Tests + Orca browser pass, gates MR Handler |
| MR Handler | claude | Ready (non-draft) GitLab MRs and MR fixes |
| Daily Report | codex (gpt-6-sol) | Weekday 08:30 WIB GitLab report |
| Teman Diskusi | claude | Discussion partner |
| Flutter Engineer | claude | mobile_stellar Flutter app |
| Workspace cleanup | antigravity | Finds finished/abandoned workspaces |

## Set up on the other laptop

1. Install Orca, `git`, `glab` (`glab auth login --hostname gitlab.att.id`), and the Claude plugin `mattpocock-skills`. Clone `monorepo_stellar` to `C:\Users\Lenovo YOGA\Documents\Work\monorepo_stellar` (the Daily Report prompt uses that path; edit `bots/daily-report/memory/daily-report-prompt.md` if it differs).
2. In Orca, create each bot above with **the same name and agent** (or ask Bot Maker there to show the Create bot cards).
3. `git clone` this repo, then in PowerShell:
   ```powershell
   & .\restore.ps1
   ```
4. On **one** laptop only:
   ```powershell
   & .\setup-automations.ps1
   ```

## Keeping both laptops in sync

The two sets of bots don't sync by themselves. After bots learn something worth keeping: `& .\export.ps1`, commit, push; on the other laptop: `git pull`, `& .\restore.ps1`.
