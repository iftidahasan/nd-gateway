# Project TODO

Status key: `[ ]` not started · `[~]` in progress · `[x]` verified complete. Do not mark complete without evidence.

## P0 — Baseline and safety
- [ ] Inspect and stabilize Android Gradle project; document exact JDK/AGP/SDK requirements.
- [ ] Inspect and stabilize NestJS baseline; add configuration validation and health endpoint.
- [ ] Add CI for backend build/tests and Android build/tests.
- [ ] Confirm target Android versions, phone models, carriers, and dual-SIM test matrix.
- [ ] Review Android telephony permission/role eligibility for private distribution.
- [ ] Confirm hosting region, budget, data retention, and operator/legal requirements.

## P1 — Secure backend foundation
- [ ] Implement admin authentication and MFA strategy.
- [ ] Implement one-time expiring device pairing.
- [ ] Implement per-device token hashing, rotation, revocation, and device disablement.
- [ ] Enforce organization/device authorization on every route.
- [ ] Add database migration system and tenant-isolation tests.
- [ ] Add structured redacted logs, rate limits, and audit events.

## P2 — Durable command pipeline
- [ ] Implement command state machine, atomic claim, leases, expiry, and attempt history.
- [ ] Implement idempotency and UNKNOWN_RESULT reconciliation.
- [ ] Add fake telecom adapter and failure/concurrency tests.
- [ ] Define FCM wake-up flow without making FCM authoritative.

## P3 — Android foundation
- [ ] Implement secure onboarding and pairing.
- [ ] Implement heartbeat, connectivity monitoring, and device capability snapshot.
- [ ] Implement local durable queue and safe network retry.
- [ ] Implement dual-SIM subscription discovery and change detection.
- [ ] Document reboot/Doze/force-stop/OEM limitations on physical devices.

## P4 — Telecom capabilities
- [ ] Implement outgoing SMS after permission/policy gate.
- [ ] Decide inbound SMS scope and implement only the approved permitted approach.
- [ ] Implement user-confirmed call initiation.
- [ ] Add automatic call mode only with explicit authorization and audit controls.
- [ ] Implement supported call lifecycle events and SIM attribution.
- [ ] Add physical-device tests using controlled numbers.

## P5 — Operations and integration
- [ ] Add admin device/command/audit views and operational alerts.
- [ ] Define retention, deletion, export, and backup/restore procedures.
- [ ] Implement optional sandbox-only ERP HTTPS adapter; keep disabled by default.
- [ ] Complete security review, signed private APK release, upgrade/rollback, and support docs.

## Current scaffold gaps

Real telecom execution, production authentication, device pairing/token lifecycle, command processing, incoming SMS sync, call events, FCM, database migrations, and production observability are not yet implemented. See [IMPLEMENTATION_ROADMAP.md](docs/IMPLEMENTATION_ROADMAP.md).
