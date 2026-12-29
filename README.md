# ND Gateway — Android Communication Gateway

A separate Android device gateway for sending and receiving SMS, initiating calls, and synchronizing communication events with a dedicated cloud API. Designed for multiple Android devices and dual-SIM phones.

> **Status: starter scaffold / implementation not production-ready.** The repository currently contains foundational Android and NestJS scaffolding, a draft OpenAPI contract, and a PostgreSQL schema. Real SMS/call execution, secure device pairing, durable command processing, production authentication, push notifications, and end-to-end device testing still need implementation.

## Non-negotiable safety boundary

- This is a standalone service. The existing live ERP must remain untouched and available.
- Never connect to, migrate, inspect, or modify the live ERP database.
- Never deploy this service into the ERP release pipeline or reuse ERP credentials, secrets, database, or infrastructure.
- ERP integration is optional, disabled by default, and must use a documented HTTPS API adapter after sandbox approval.
- Never put server, ERP, or organization-admin credentials in the Android APK.
- Do not send messages, place calls, or access inbox/call-log data without explicit authorization and applicable Android permission/policy eligibility.

## Approved product direction

- Multi-device deployment with a separate cloud backend.
- Android devices may use Wi-Fi or mobile data.
- Dual-SIM support is required; use Android subscription IDs, not assumptions that SIM slot index equals subscription ID.
- Required product capabilities: outgoing/incoming SMS where permitted, call initiation, call lifecycle events/history, device health, and synchronization.
- Call initiation must support both user-confirmed and explicitly authorized automatic modes, with safe defaults and auditable controls.
- Private APK sideload distribution is intended. Sideloading does not bypass Android permissions or platform restrictions.
- Target Android version and exact device/OEM compatibility are not yet confirmed. Do not guess; record findings during device discovery.

## Repository map

| Path | Purpose |
|---|---|
| `AGENTS.md` | Mandatory instructions for AI coding agents |
| `android/` | Kotlin / Jetpack Compose Android application |
| `backend/` | NestJS API service |
| `database/schema.sql` | PostgreSQL schema draft |
| `contracts/openapi.yaml` | Draft API contract |
| `docs/ARCHITECTURE.md` | System architecture and data flow |
| `docs/AI_AGENT_GUIDE.md` | Agent workflow and implementation rules |
| `docs/DECISIONS.md` | Approved decisions and unresolved questions |
| `docs/IMPLEMENTATION_ROADMAP.md` | Phased delivery plan and acceptance gates |
| `docs/SECURITY_MODEL.md` | Threat model and security requirements |
| `docs/ANDROID_PERMISSIONS.md` | Android permissions and policy constraints |
| `docs/DEVELOPMENT.md` | Local setup, commands, and verification |
| `docs/DEPLOYMENT.md` | Separate backend deployment guidance |
| `docs/TEST_PLAN.md` | Acceptance and regression tests |
| `TODO.md` | Current implementation backlog |
| `CHANGELOG.md` | Human-readable project changes |

## Read first

1. [AGENTS.md](AGENTS.md) — mandatory rules.
2. [AI agent guide](docs/AI_AGENT_GUIDE.md) — task workflow and source-of-truth order.
3. [Architecture](docs/ARCHITECTURE.md) and [decisions](docs/DECISIONS.md).
4. [Implementation roadmap](docs/IMPLEMENTATION_ROADMAP.md) and [TODO](TODO.md).
5. Read the relevant Android, backend, database, API, security, and test docs before editing that area.

## Technology baseline

- Android: Kotlin, Jetpack Compose, Android SDK (exact supported API range to be established).
- Backend: NestJS / TypeScript.
- Database: PostgreSQL.
- API: versioned HTTPS REST API; OpenAPI contract is currently a draft.
- Push: FCM may be used as a wake-up hint only. The server-side durable queue remains the source of truth.

Do not upgrade major framework versions or add infrastructure dependencies without checking compatibility and documenting the reason.

## Local development

See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md). The Android project is under `android/`; the backend is under `backend/`.

## Delivery principles

- Implement in small, reviewable phases. Do not attempt every telecom feature in one change.
- Keep sensitive permissions out until the relevant feature is implemented and its policy/role eligibility is verified.
- Prefer least privilege, per-device credentials, revocation, audit logs, idempotency, expiry, and explicit command state transitions.
- Telecom side effects are not exactly-once. Ambiguous outcomes must be reconciled; never blindly retry a possibly submitted SMS or call.
- Test on physical target devices and document OEM/Android limitations. Emulator success is not proof of SIM compatibility.
- Update `TODO.md`, `CHANGELOG.md`, and relevant technical docs with every meaningful implementation change.
- Never claim a feature is complete, secure, or tested without evidence.

## Current limitations

The current scaffold does not yet provide production authentication, pairing/token lifecycle, command claiming, real SMS/call execution, incoming SMS synchronization, call-log access, FCM delivery, database migrations, or production observability. See [TODO.md](TODO.md) for the tracked work.

## License

No license has been selected yet. Do not assume this public repository grants permission to reuse or redistribute the code. Add an explicit license only after the owner chooses one.
