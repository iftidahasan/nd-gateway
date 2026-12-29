# AI Agent Instructions

These instructions apply to the entire repository. Read this file before inspecting or editing code.

## 1. Mission and project boundary

Build ND Gateway: a standalone Android + cloud service that connects multiple Android phones to a dedicated API for SMS, call initiation, and communication-event synchronization.

**The existing live ERP is out of scope and must not be disrupted.** This repository is not the ERP. Do not access or modify the ERP production database, schema, source code, credentials, deployment, domain, services, or release pipeline. Do not add direct database connectivity to the ERP. Any future ERP integration must be an optional HTTPS adapter, disabled by default, tested against a sandbox, and explicitly approved.

## 2. Read before acting

For every task:
1. Read this file.
2. Read [docs/AI_AGENT_GUIDE.md](docs/AI_AGENT_GUIDE.md).
3. Read the relevant sections of [docs/DECISIONS.md](docs/DECISIONS.md), [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md), [docs/IMPLEMENTATION_ROADMAP.md](docs/IMPLEMENTATION_ROADMAP.md), and [TODO.md](TODO.md).
4. Read domain-specific docs before changing that domain:
   - Android/telephony: `docs/ANDROID_PERMISSIONS.md`
   - Security/auth/device trust: `docs/SECURITY_MODEL.md`
   - API: `contracts/openapi.yaml`
   - Database: `database/schema.sql`
   - Deployment: `docs/DEPLOYMENT.md`
   - Testing: `docs/TEST_PLAN.md` and `docs/DEVELOPMENT.md`
5. Inspect the actual implementation and current git diff before editing. Do not rely on this documentation as proof that code already exists.

Do not load every document for a narrow task. Follow the relevant links and keep the investigation focused.

## 3. Approved product constraints

- Separate cloud backend and separate PostgreSQL database.
- Multi-device deployment; Android clients may use Wi-Fi or mobile data.
- Dual-SIM capability is required. Resolve active subscriptions using Android subscription APIs; never equate slot index with subscription ID.
- Product scope includes outgoing/incoming SMS where permitted, call initiation, call lifecycle events/history, device health, and synchronization.
- Call initiation must support user-confirmed and explicitly authorized automatic modes. User confirmation is the safe default.
- APK distribution is intended to be private/sideloaded. Sideloading does not bypass runtime permissions, restricted permissions, default-handler roles, or Google Play/platform policy.
- Target Android versions and device/OEM matrix remain unconfirmed. Do not invent compatibility claims.
- FCM is only a wake-up hint; durable server-side commands are the source of truth.

## 4. Hard safety and privacy rules

- Never read, copy, log, upload, or retain unrelated personal SMS, OTPs, contacts, or call-log records.
- Collect only data required for an explicitly enabled gateway feature. Make data retention and deletion behavior explicit.
- Never silently enable automatic calling or messaging. Require an authorized organization policy, device-level opt-in, auditable settings, and visible status.
- Never place a call or send an SMS in tests to an uncontrolled number. Use test SIMs and numbers owned/controlled by the project operator.
- Never include real API keys, tokens, passwords, private certificates, production phone numbers, or personal message content in source, fixtures, logs, screenshots, commits, or docs.
- Use environment variables/secret management; commit only sanitized `.env.example` files.
- Never put backend, ERP, or organization-admin secrets in the APK.
- Enforce organization and device authorization server-side on every protected request. Do not trust client-supplied organization IDs.
- Use TLS for all remote traffic. Do not weaken TLS validation to make development work.
- Never blindly retry a telecom command after an ambiguous result. Use idempotency, leases, expiry, attempt records, and an UNKNOWN_RESULT/reconciliation path.
- Do not add broad SMS, call-log, contacts, accessibility, notification-listener, or device-admin permissions without a feature-specific justification and policy review.

## 5. Engineering rules

- Keep Android, backend, database, and API contract responsibilities separate.
- API contract, database schema, and implementation must agree. Update all affected artifacts together.
- Use versioned API routes and validated DTOs. Reject unknown or malformed input where appropriate.
- Use explicit command state transitions and server-side authorization.
- Use database migrations for schema evolution once a migration system is introduced. Do not treat edits to the initial schema as production migrations.
- Keep secrets and configuration out of source code.
- Prefer small, focused changes. Do not refactor unrelated code or reformat entire files without need.
- Preserve existing behavior unless a requested change explicitly alters it.
- Add tests for new behavior and regression tests for fixes.
- Do not claim Android background execution is guaranteed. Document Doze, force-stop, OEM battery management, and connectivity limitations.
- Do not claim a capability works on all Android versions or devices without physical-device evidence.

## 6. Required task workflow

1. State the task's scope and inspect current implementation, docs, git status, and relevant tests.
2. Identify assumptions, platform restrictions, and affected files.
3. If a product/security/API/database decision is missing and materially changes behavior, ask the owner before committing to it. Do not invent a decision.
4. Implement the smallest complete change.
5. Add/update tests and relevant docs.
6. Run the checks appropriate to changed components:
   - Backend: `cd backend && npm test` and `npm run build`.
   - Android: from `android/`, run available Gradle unit tests and lint; run `assembleDebug` when build configuration permits.
   - API/schema: validate OpenAPI and SQL using available validators or a disposable local PostgreSQL instance; never use production data.
   - Docs-only: check links, paths, consistency, and whitespace.
7. Report commands actually run and their exact outcomes. If a command cannot run, state why; do not imply it passed.
8. Update `TODO.md` for task status and `CHANGELOG.md` for meaningful user-visible or architectural changes. Sync affected architecture/API/database/security/test/deployment docs.
9. Review `git diff --check` and `git diff`. Do not commit or push unless explicitly requested.

## 7. Documentation ownership

- `AGENTS.md`: short mandatory repository-wide rules and routing.
- `docs/AI_AGENT_GUIDE.md`: workflow, source-of-truth order, task handoff/report format.
- `docs/DECISIONS.md`: approved decisions, unresolved questions, and decision changes.
- `docs/ARCHITECTURE.md`: system boundaries, components, data flow, reliability.
- `docs/IMPLEMENTATION_ROADMAP.md`: phases and exit criteria.
- `docs/SECURITY_MODEL.md`: threat model and security controls.
- `docs/ANDROID_PERMISSIONS.md`: Android role/permission/platform constraints.
- `contracts/openapi.yaml`: API contract.
- `database/schema.sql` and future migrations: database structure.
- `docs/TEST_PLAN.md`: acceptance and regression coverage.
- `docs/DEPLOYMENT.md`: deployment and operations.
- `TODO.md`: current work queue; keep it actionable.
- `CHANGELOG.md`: dated summary of meaningful changes.

Avoid duplicating detailed rules. Link to the owning document instead.

## 8. Completion report

At the end of a task, report concisely:
- What changed.
- Files changed.
- Tests/checks run and results.
- Known limitations or unresolved decisions.
- Whether TODO/CHANGELOG/docs were updated.
- Explicitly confirm that the live ERP was not touched.
