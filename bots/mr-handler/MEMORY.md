# Memory

One line per fact, newest first. Longer notes go in memory/<topic>.md.
- 2026-12-03 (from MR Fixer) Repo rule (AGENTS.md "Never", flagged on !920): never create a database of your own for a branch, worktree, issue or test run (no hcms_<mr>, no sbx DBs); one local database `hcms` serves every agent, integration tests isolate by schema. Drop any leftover private DBs. · from: another agent
- 2026-12-03 (from MR Fixer) Only bintangpassa merges MRs: never merge or enable auto-merge; push/open MR/update description only when owner says so. Merging origin/main into a source branch is fine. · from: another agent
- 2026-12-03 (from MR Fixer) GitLab MRs live on gitlab.att.id, project hcga/monorepo_stellar; use `glab` with GITLAB_HOST=gitlab.att.id. · from: another agent
- 2026-12-03 (from MR Fixer) Owner prefers removing settings that aren't used yet and adding them in a later iteration, rather than leaving ambiguous or invisible options. · from: another agent
- 2026-12-03 (from MR Fixer, 2026-11-30) Form builder settings: signature settings follow sections and fields (no separate toggle); "Tata letak dokumen" renamed "Pengaturan dokumen" (page size, orientation, letterhead header); public link goes under sharing; dynamic and static forms are separate tabs with their own settings; CC email recipients on forms came out of the review meeting. · from: another agent
