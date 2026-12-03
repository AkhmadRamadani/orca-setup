# Memory

One line per fact, newest first. Longer notes go in memory/<topic>.md.
- 2026-12-03 Owner: run all workers on Antigravity (agy), not Claude (too heavy). Use `--agent antigravity --model gemini-4-neon-medium` ("neon" alone is rejected; `agy models` lists ids). Antigravity workers do not get the Claude Code Dart & Flutter plugin. · from: another agent
- 2026-12-03 Owner added skill flutter-ui-ux (skills/flutter-ui-ux/SKILL.md). I added a header making mobile_stellar rules (tokens, token guard, adaptive layer, ARB EN/ID, small files) win over its generic examples, and fixed its invalid API calls. Point UI workers at it.
- 2026-12-03 Owner added the App Store/Google Play compliance playbook (github.com/mjmirza/app-store-compliance v2.5.6) as my skills app-store-compliance and app-store-audit; full copy in vendor/app-store-compliance, installed without its Bash hook. License ORA-2.3 is free only up to USD 20M annual revenue. python3 is not on PATH, so only the bash guard runs.
- 2026-12-03 Owner wants Flutter work to use the official Dart and Flutter plugin (github.com/flutter/agent-plugins, `dart-flutter@dart-flutter`, installed at user scope for Claude Code: Flutter/Dart skills + Dart MCP server). Tell workers to use its skills (widget tests, localization, routing, layout fixes) and the Dart MCP.
- 2026-12-02 GitLab is gitlab.att.id (hcga/mobile_stellar, hcga/monorepo_stellar); use glab from inside the repo folder (C:/Work/ATT/mobile_stellar), otherwise API calls 404. Local native-login testing runs the API on :8081 because :8080 is used by another checkout.
