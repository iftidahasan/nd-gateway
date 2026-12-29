# Security and Privacy Model

## Scope and assets

Protect:
- Organization and administrator identities.
- Per-device identities, pairing codes, and device tokens.
- Queued SMS/call commands and execution results.
- Incoming SMS content/metadata where collection is explicitly permitted.
- Call event metadata and audit records.
- Backend secrets, signing keys, database backups, and deployment configuration.

The existing ERP and its production data are explicitly outside this system's trust boundary.

## Trust boundaries

1. Admin/operator to Gateway API.
2. Gateway API to PostgreSQL.
3. Android device to Gateway API over untrusted networks.
4. Android app to Android OS telephony services and SIM/operator network.
5. Optional future ERP adapter to a sandboxed ERP HTTPS API.

Never trust a device merely because it has a valid device identifier. Authenticate each device and authorize every resource access.

## Required controls

### Enrollment and device credentials
- Pairing codes must be cryptographically random, single-use, short-lived, rate-limited, and stored hashed.
- Device tokens must be high entropy, stored hashed server-side, transmitted only over TLS, and stored using Android secure storage backed by Android Keystore where applicable.
- Support token rotation, immediate revocation, device disablement, and audit records.
- Bind every device to one organization; derive organization scope from authenticated identity, not request payload.

### API and tenant isolation
- Validate all request DTOs and reject malformed or oversized payloads.
- Enforce organization and device ownership in service-layer authorization on every endpoint.
- Use parameterized database access and least-privilege database roles.
- Add database-level tenant protections/RLS where appropriate and test cross-tenant denial.
- Apply rate limits to pairing, login, command creation, polling, and event ingestion.
- Restrict CORS to explicitly configured admin origins; do not use wildcard origins with credentials.

### Telecom command safety
- Require explicit authorization for each command type and device capability.
- Default calls to user confirmation. Automatic mode requires explicit opt-in, scoped policy, limits, visible state, and audit history.
- Validate destination numbers, message size, command expiry, schedule, and per-device limits.
- Use idempotency keys, leases, attempt records, and explicit state transitions.
- Treat ambiguous send/call submission as UNKNOWN_RESULT. Reconcile before any retry.
- Keep a kill switch to disable command issuance per organization/device.

### Sensitive data
- Do not collect OTPs or unrelated personal messages by default.
- Minimize message content and call metadata. Prefer gateway-scoped events over full system inbox/call-log access.
- Define retention periods and deletion workflows before production use.
- Redact phone numbers, message content, tokens, and personal identifiers from logs and telemetry.
- Encrypt backups and restrict access to production data.
- Never include production data in fixtures, test snapshots, bug reports, or screenshots.

### Android client
- Request permissions only immediately before the feature needs them and explain why.
- Handle denial, one-time grants, revocation, role changes, and unsupported APIs.
- Do not use accessibility services, notification listeners, device-admin APIs, or default-handler roles as permission workarounds.
- Protect local tokens and queued events; do not expose secrets in exported components or debug logs.
- Make automatic operation visible and disableable by the authorized user/operator.

### Deployment and operations
- HTTPS/TLS only; keep secrets in environment/secret manager.
- Separate Gateway host, database, backups, and CI/CD from ERP.
- Keep administrative access restricted; enable MFA where available.
- Maintain audit logs, security updates, backup/restore tests, incident response, and token-revocation procedures.

## Threat scenarios to test

- Stolen or leaked device token.
- Replayed/guessed pairing code.
- Device A requesting Device B's commands or events.
- Cross-organization identifier manipulation.
- Duplicate command delivery or concurrent polling.
- Android app killed after telecom submission but before result sync.
- Network loss during SMS/call submission.
- Malicious/compromised device sending forged events.
- Excessive SMS/call command creation or abusive destinations.
- Sensitive content leaked through logs, analytics, crash reports, or backups.
- ERP credentials or network access accidentally introduced into this project.

## Security review gate

Do not enable real telecom execution or production ERP integration until the relevant threat scenarios, authorization rules, retention, platform eligibility, and incident controls have been reviewed and tested.
