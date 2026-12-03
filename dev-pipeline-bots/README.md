# Orca Dev Pipeline Bots

Clean 4-bot engineering pipeline for `monorepo_stellar`:

```mermaid
flowchart LR
    Owner -->|Task / Issue| HOT["Head of Tech (claude)"]
    HOT -->|Grills spec in rounds| Owner
    HOT -->|Confirmed Plan| Worker["Worker (cursor / agy / claude)"]
    Worker -->|Worktree + Diff + Spec| Tester["Tester (antigravity)"]
    Tester -->|FAIL: Bug Report| Worker
    Tester -->|PASS + Evidence| MR["MR Handler (claude)"]
    MR -->|Ready MR / Fixes| GitLab["GitLab (gitlab.att.id)"]
```

## Bots in This Folder

| Folder | Orca Bot Name | Agent / Model | Role |
|---|---|---|---|
| `head-of-tech/SOUL.md` | **Head of Tech** | `claude` (Claude Opus 5.5 medium) | Reads GitLab/codebase, grills all open spec decisions with owner, writes the implementation plan, hands off to Worker. |
| `worker/SOUL.md` | **Worker** | `cursor` (Grok models) — fallback `antigravity` (Neon medium) / `claude` (Sonnet 5.5 medium) | Strictly executes HOT's plan in a repo worktree, runs local checks, hands off to Tester. |
| `tester/SOUL.md` | **Tester** | `antigravity` | Derives test spec from HOT's plan + Worker's diff, runs tests & Orca browser pass, gates handoff to MR Handler (or sends bugs back to Worker). |
| `mr-handler/SOUL.md` | **MR Handler** | `claude` | Creates ready (non-draft) GitLab MRs after Tester passes, and handles MR fixes (review feedback, CI failures, conflicts). |

## Cleanup Checklist (Existing Orca Bots)

Delete these overlapping bots in the **Orca UI** (Orca CLI does not have `orca bot rm`):
- **Griller...** → absorbed into **Head of Tech**
- **Spec drafting** → absorbed into **Head of Tech**
- **MR Fixer** → replaced by **MR Handler**
- **Pull request review** *(optional — remove if you don't need a separate standalone reviewer)*

Keep as needed (unrelated to the core pipeline):
- **Flutter Engineer**, **Translator**, **Daily Review**, **Workspace cleanup**

Orphaned folders on disk in `~/.orca/bots/` (already removed from Orca UI):
- `daily-standup-notes`
- `security-check`

## Setup in Orca

1. **Create the 3 new bots in Orca UI** (keep your existing **Head of Tech** bot so you preserve its `MEMORY.md`):
   - **Worker** — agent: `cursor` (select Grok model in Orca UI, or `antigravity` / `claude`)
   - **Tester** — agent: `antigravity`
   - **MR Handler** — agent: `claude`
   *(Orca automatically creates `~/.orca/bots/worker`, `~/.orca/bots/tester`, and `~/.orca/bots/mr-handler`.)*

2. **Sync the `SOUL.md` files into Orca**:
   ```powershell
   & "C:\Users\Lenovo YOGA\orca\dev-pipeline-bots\sync-to-orca.ps1"
   ```
   To also remove the 2 orphaned folders (`daily-standup-notes`, `security-check`):
   ```powershell
   & "C:\Users\Lenovo YOGA\orca\dev-pipeline-bots\sync-to-orca.ps1" -CleanOrphans
   ```

3. **Optional**: If you want to preserve useful memory from `MR Fixer` (`~/.orca/bots/mr-fixer/MEMORY.md`), copy the repo rules you still want into `~/.orca/bots/mr-handler/MEMORY.md` before deleting `MR Fixer` in Orca UI.
