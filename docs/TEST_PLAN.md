# Acceptance test plan

## Backend
- Device pairing code is single-use and expires.
- Device token can be rotated and revoked.
- Device A cannot read Device B commands/events.
- Organization A cannot access Organization B data.
- Command claim is atomic under concurrent polling.
- Idempotency key prevents duplicate command creation.
- Expired commands cannot execute.
- Ambiguous telecom outcome becomes UNKNOWN_RESULT, not blind retry.

## Android
- App runs without sensitive permissions.
- Detects Android version and device model.
- Detects active SIM subscriptions without assuming slot equals subscription ID.
- Wi-Fi/mobile connectivity changes are reflected.
- Offline events persist locally and sync later.
- Reboot/Doze/force-stop behavior is documented per device.
- SMS and call flows are tested only on controlled numbers and after permission eligibility review.

## ERP isolation
- No production ERP DB connection exists.
- No existing ERP schema migration is included.
- ERP adapter is disabled by default.
- Sandbox integration does not change existing business workflows.
