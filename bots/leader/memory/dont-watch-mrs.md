---
name: dont-watch-mrs
description: After a push or MR creation, report it and stop; never watch the MR
metadata:
  type: feedback
---
Owner (2026-12-03): once work is pushed or an MR is created, just say so and stop. Do not watch the MR (saves tokens).

**Why:** watching burns tokens.
**How to apply:** tell workers in the spec to report "pushed"/"MR created" and then finish; make no watch-pr waits and no polling. Matches SOUL.md "no watching MRs after handoff".
