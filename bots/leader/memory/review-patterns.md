---
name: review-patterns
description: Recurring MR reviewer feedback on monorepo_stellar; read before every plan and put the matching items in the plan's Reviewer lens
metadata:
  type: project
---

One line per pattern, newest first, with the MR where it came up.

- 2026-11-30 Never a private database per branch/worktree/MR (hcms_<mr>, sbx); shared `hcms` only, integration tests isolate by schema (!920).
- 2026-11-30 Remove settings that aren't used yet instead of leaving ambiguous or invisible options; add them in a later iteration (form builder review).
