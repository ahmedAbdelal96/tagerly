---
name: tagerly-delivery
description: "Use when planning a Tagerly task, finishing a phase, reviewing a PR, committing, integrating Git branches, preparing handoff or releasing a build."
---

# Task delivery and review

## Start
- Read `AGENTS.md`, current context/roadmap and relevant decision register. Identify current branch, `git status`, existing changes and exact owner-authorized task. Read only relevant docs and code. Announce role (Backend / UI / Integration / QA / Release), scope, gates and affected requirements. Work sequentially: no UI implementation during backend phases; no unapproved cross-role changes. Do not run a full audit for every small change.
- Select applicable skills. Keep always-on rules in AGENTS, stable business policies in docs, task procedure in skills. If conflict: safety and confirmed business rules first; unresolved policy blocks affected slice, not all independent work. Do not bypass owner phase gate.

## Review before completion
- Review diff for duplicate logic, inappropriate imports, naming/comments, public contracts, schema constraints, generated code, secrets, side effects, unnecessary dependencies, migrations and backward compatibility. Check test and query evidence. Remove only artifacts you created and that are safe to remove; never discard user modifications.
- Keep docs current: one authoritative rule, cross-reference instead of duplicate reports; record confirmed owner decision with ID and evidence. Avoid sprawling docs for small changes. Document public contract changes, migration and known limitations. Do not create a new phase without owner approval.
- Use descriptive commits (e.g. `fix(db): preserve multi-line purchase price events`), small coherent diff. Keep lockfile and generated files according to repo policy. Never commit private signing/license keys, secrets, customer data, machine SDK paths, build artifacts, unapproved certificates. Inspect status and history; no force push, destructive reset, rewrite or deletion. Only push/merge when authorized; preserve remote/local unrelated histories with explicit reviewed integration. Current Draft PRs and TLS blocker are context, not permission to merge or bypass.
- For security/device gates, do not label debug-signed test build production. Android verification, ABI, update/restore and low-end performance are mandatory before commercial release. Don't repeat known blocked commands unnecessarily unless environment changed; report exact owner action.
- Never approve a commercial release without data-preservation and migration
  acceptance for every supported upgrade path, including encrypted fixtures,
  failure/retry recovery and update-over-existing-APK evidence.
- Require meaningful diagnostic events for future business operations,
  migrations, backup/restore workers and critical error paths. Verify the
  allowlist/privacy boundary and ensure logging failures cannot change business
  outcomes.

## Handoff format
1. Role, scope and commit/branch (actual).
2. Implemented behavior, changed files and requirement/decision IDs.
3. Verification commands/results; measurements with platform, limitations; tests failed/blocked/not run.
4. Remaining risks and approvals needed; no fabricated success.
5. Next recommended bounded task and responsible Agent. Before handoff to UI Agent, provide stable commands/read-model interfaces, examples, typed errors, paging/validation/save semantics and tests; no direct SQL or production mocks. No UI work until owner explicitly transfers stage.
