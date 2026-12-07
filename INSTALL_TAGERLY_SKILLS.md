# Tagerly project skills — installation and usage

Version: 1.0 | Prepared against PR #2 (Phase 3.1). No application code is changed by this package.

## Install
1. Extract the archive directly into `G:\projects\tagerly` (not another nested folder). Preserve existing `.agents` content; inspect any name collision before replacing.
2. Merge `AGENTS_SKILLS_ADDENDUM.md` into the existing root `AGENTS.md` once; do not overwrite the root file. This standalone addendum may then be removed if desired after confirming the merge.
3. Open a new Codex session at the repository root. Use `/skills` where supported or type `$` to verify the nine skills are available. If not discovered, read the exact `.agents/skills/.../SKILL.md` path; verify installed Codex version and trusted project configuration. No global installation required.
4. Review `git status` and `git diff`, validate Markdown/frontmatter and references. Commit only the skills and approved AGENTS merge. Do not run Phase 3.2 automatically. Do not push unless authorized.

## Skills routing
| Task | Explicit skills |
|---|---|
| Backend core | `$tagerly-engineering` `$tagerly-database` `$tagerly-testing` `$tagerly-delivery` |
| Purchase/sale/costing | add `$tagerly-business-engine` `$tagerly-performance` |
| Schema upgrade/backup | add `$tagerly-data-safety` |
| Future UI agent | `$tagerly-engineering` `$tagerly-flutter-ui` `$tagerly-mobile-ux` `$tagerly-testing` `$tagerly-delivery` |
| Performance review | `$tagerly-performance` and relevant layer skill |

## Installation-only prompt
```text
Install the Tagerly project skills already extracted into .agents/skills/.
Read current AGENTS.md, PROJECT_CONTEXT.md and the latest approved phase/decision register.
Merge AGENTS_SKILLS_ADDENDUM.md into AGENTS.md without replacing existing rules.
Validate nine SKILL.md manifests, names, unique scope descriptions and relative references.
Check each skill against the existing architecture, naming, packages and current backend-only phase. Correct actual conflicts only; preserve owner approvals and do not invent accounting decisions.
Check skill discovery if supported by this Codex environment. Otherwise report that discovery was not tested and confirm manual paths.
Do a dry-run routing check for Phase 3.2 (backend only), a future UI task, and a database migration; no application source changes.
Review diff, record findings, and commit only skills/instructions changes if authorized. Do not push or start Phase 3.2. No new dependencies, Flutter code, migrations, UI or financial workflows.
Stop and report installed skills, exact changes, checks, and remaining issues.
```

## Notes
These are repository-specific guidance files, not executable enforcement. Automated lint/test/CI gates remain necessary and will be implemented or refined under a separately authorized code task. No accounting approvals are granted; Q-01 is confirmed and other gates retain their current documented status. Android/TLS blockers remain. Existing source conventions take precedence over illustrative names where consistent with architecture.

Official references: [Codex skills](https://learn.chatgpt.com/docs/build-skills), [Effective Dart](https://dart.dev/effective-dart), [Flutter architecture](https://docs.flutter.dev/app-architecture/recommendations), [Flutter performance](https://docs.flutter.dev/perf/best-practices), [Drift docs](https://drift.simonbinder.eu/), [SQLite query planner](https://www.sqlite.org/queryplanner.html).
