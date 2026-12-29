# Implementation Roadmap

This roadmap is a plan, not a statement that features are already implemented. Track live status in [TODO.md](../TODO.md). Follow the gates in order unless the owner approves a change.

## Phase 0 — Baseline and device discovery

**Goal:** establish a reproducible build and confirm real target-device capabilities before requesting sensitive permissions.

- Inspect and stabilize Android Gradle configuration and NestJS scaffold.
- Add CI checks for backend and Android builds/tests.
- Record target phone manufacturer/model, Android release/API level, SIM/operator setup, default SMS/Phone role status, and battery/background behavior.
- Validate two-SIM subscription discovery and network switching on physical devices.
- Review current Android and distribution policy for every proposed restricted permission.

**Exit gate:** clean baseline builds; device matrix recorded; permission feasibility documented; no production ERP dependency.

## Phase 1 — Backend foundation and device identity

**Goal:** secure device enrollment and health reporting without telecom execution.

- Add configuration validation, health endpoint, structured redacted logging.
- Design admin authentication and organization/device authorization.
- Implement one-time expiring pairing codes, token hashing, rotation, revocation, and device ownership.
- Implement authenticated heartbeat and device capability snapshot.
- Add database migrations, indexes, constraints, audit events, and tenant isolation tests.
- Define rate limits and abuse controls.

**Exit gate:** device A cannot access device B or another organization; pairing is single-use/expiring; token revocation works; security tests pass.

## Phase 2 — Durable command pipeline (no real telecom side effects)

**Goal:** safely deliver and acknowledge mock commands.

- Implement command creation, validation, scheduling, expiry, leases, atomic claim, acknowledgement, attempt history, and result submission.
- Implement idempotency and explicit command state transitions.
- Add UNKNOWN_RESULT and reconciliation workflow for ambiguous outcomes.
- Use a fake telecom adapter in automated tests.
- Keep FCM optional and non-authoritative.

**Exit gate:** duplicate delivery/concurrent polling/restarts do not create unsafe duplicate work; expired/revoked-device commands cannot execute.

## Phase 3 — Android device agent foundation

**Goal:** connect Android devices reliably without sensitive telephony permissions.

- Implement onboarding/pairing, secure token storage, authenticated heartbeat, config sync, and connectivity state.
- Add local durable event/command storage and retry/backoff for safe network operations.
- Implement lifecycle-aware workers and visible permission/device health status.
- Handle reboot, process death, Doze, force-stop, and OEM battery restrictions honestly.
- Implement dual-SIM capability discovery without assuming a slot maps to a stable subscription ID.

**Exit gate:** physical devices pair, authenticate, heartbeat, survive normal process/network interruptions, and recover without data loss.

## Phase 4 — Controlled outgoing SMS

**Goal:** add one explicitly authorized SMS path on validated devices.

- Complete permission and policy review for target Android versions/distribution.
- Add explicit user/organization controls, destination validation, rate limits, audit trail, and per-device capability checks.
- Add multipart handling and accurate submission/delivery status distinctions where supported.
- Add idempotency and UNKNOWN_RESULT reconciliation; never blindly resend after ambiguous submission.
- Test only with controlled SIMs and numbers.

**Exit gate:** permission denial/revocation is safe; duplicate commands do not cause duplicate sends; outcomes and limitations are visible and auditable.

## Phase 5 — Incoming SMS events

**Goal:** synchronize only the permitted and explicitly configured inbound scope.

- Decide whether the product needs gateway-originated messages only or default-SMS-handler inbox capability.
- Validate Android role eligibility and applicable platform policy before implementation.
- Minimize stored content; define retention, redaction, deletion, and OTP exclusion.
- Deduplicate events and support offline buffering/sync.
- Test sender identity, SIM/subscription attribution, multipart messages, reboot, and revoked permissions.

**Exit gate:** collection scope is documented and consented; no unrelated inbox/OTP collection; deduplication and deletion behavior verified.

## Phase 6 — Call initiation and call events

**Goal:** provide controlled call workflows and reliable lifecycle events.

- Implement user-confirmed call initiation first.
- Add automatic mode only behind explicit, auditable organization and device authorization.
- Validate SIM selection and supported call APIs on each target device.
- Capture gateway-originated call lifecycle events where platform APIs permit.
- Do not assume unrestricted call-log access; review restricted permission/role eligibility.
- Handle unavailable SIM, denied permission, busy/no-answer, interrupted call, and ambiguous outcome.

**Exit gate:** safe default is confirmation; automatic mode cannot be enabled silently; events are correctly attributed and tested on physical devices.

## Phase 7 — Admin operations and optional ERP adapter

**Goal:** manage devices and integrate only through a sandboxed API boundary.

- Add device fleet status, token revocation, capability view, command history, audit search, and operational alerts.
- Define retention and deletion controls.
- Build an optional HTTPS ERP adapter only after approved endpoint documentation and sandbox credentials are provided.
- Keep adapter disabled by default; use allowlisted endpoints and scoped credentials.
- Never connect directly to ERP database or deploy with ERP.

**Exit gate:** sandbox integration passes contract and failure tests; production ERP remains isolated until separate explicit approval.

## Phase 8 — Release hardening

**Goal:** produce a maintainable private APK and operated cloud service.

- Protect Android signing keys and backend secrets.
- Add backup/restore drills, monitoring, alerting, incident response, and security review.
- Test upgrade, rollback, token rotation, device replacement, data deletion, and network outage recovery.
- Complete physical-device matrix and operator documentation.
- Publish only verified capability and compatibility claims.

**Exit gate:** reproducible release, signed APK, tested rollback/recovery, documented support matrix, and owner approval.

## Global release blockers

- Any live ERP database/source/deployment dependency.
- Unresolved permission or policy eligibility for a feature.
- Missing organization/device authorization.
- Uncontrolled telecom side effects or blind retries.
- Exposed secrets or unbounded collection of personal messages/call records.
- Claims of support without physical-device verification.
