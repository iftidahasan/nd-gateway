# Product and Architecture Decisions

This document records decisions approved by the project owner. Proposed or unconfirmed items are clearly marked.

## Approved decisions

| ID | Decision | Status | Notes |
|---|---|---|---|
| D-001 | Gateway is a separate service and database from the existing ERP. | Approved | No direct ERP database access. |
| D-002 | Deployment supports multiple Android devices. | Approved | Each device has an independent identity and revocable credential. |
| D-003 | Android devices may connect over Wi-Fi or mobile data. | Approved | Network changes and offline periods must be handled. |
| D-004 | Dual-SIM devices are in scope. | Approved | Use Android subscription IDs; slot index is display/physical-slot metadata only. |
| D-005 | Scope includes outgoing and incoming SMS where platform policy permits. | Approved | Incoming inbox access is not assumed; default SMS role/eligibility must be validated. |
| D-006 | Scope includes call initiation and call lifecycle/history events. | Approved | Do not assume unrestricted system call-log access. |
| D-007 | Both user-confirmed and automatic call modes are required. | Approved | Confirmation is the default; automatic mode requires explicit authorization and audit controls. |
| D-008 | APK distribution is intended to be private/sideloaded. | Approved | Sideloading does not bypass Android restrictions. |
| D-009 | Backend is a dedicated cloud service. | Approved | Separate host, secrets, database, backups, and deployment pipeline. |
| D-010 | FCM may wake the app but is not the command source of truth. | Approved | Durable server-side queue is authoritative. |

## Unresolved — do not guess

| ID | Question | Why it matters |
|---|---|---|
| Q-001 | Which Android versions must be supported? | Permission model, background behavior, APIs, and target SDK. |
| Q-002 | Exact phone manufacturers/models and SIM/operator combinations? | OEM restrictions, dual-SIM behavior, call/SMS API compatibility. |
| Q-003 | Which cloud provider/region and operational budget? | Hosting, data residency, backups, monitoring, and cost. |
| Q-004 | What authentication identity provider is preferred for human/admin users? | Admin login, MFA, session lifecycle. |
| Q-005 | What retention period applies to SMS content, metadata, call events, and audit logs? | Privacy, storage, deletion, and compliance. |
| Q-006 | Is broad incoming inbox synchronization actually required, or only gateway-related messages? | Default SMS role and sensitive permission eligibility. |
| Q-007 | What are the exact authorization rules for automatic calls and SMS? | Consent, abuse prevention, rate limits, auditability. |
| Q-008 | Which ERP HTTPS endpoints, if any, will be integrated after sandbox approval? | Integration scope; currently disabled. |
| Q-009 | Which country/operator-specific legal and regulatory requirements apply? | Telecom, privacy, consent, and retention compliance. |
| Q-010 | Which signing/release process and private APK distribution channel will be used? | Signing key protection, update delivery, device trust. |

## Decision change process

- Do not silently change an approved decision.
- Explain the reason, security/platform impact, migration impact, and alternatives.
- Ask the owner when approval is needed.
- Record the new decision here with date and superseded decision reference.
- Sync architecture, roadmap, API, database, tests, and README where affected.
