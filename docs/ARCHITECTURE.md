# Architecture

## Components
1. Existing ERP: unchanged; no direct database access from this project.
2. Gateway API: separate NestJS service and PostgreSQL database.
3. Android gateway fleet: individually registered devices with per-device credentials.
4. Telecom network: SIM/operator services.

## Data flow
ERP (optional adapter) -> Gateway API -> durable command queue -> Android device -> telecom operation -> result/event sync -> Gateway API.

FCM is a wake-up hint only. The server-side queue is the source of truth. Android background execution is best-effort and may be delayed by Doze, battery optimization, force-stop, or OEM restrictions.

## Command guarantees
SMS/call side effects cannot be made exactly-once by a database transaction. Use idempotency keys, command leases, expiry, attempt records, and `UNKNOWN_RESULT` reconciliation. Never blindly retry an SMS when the previous attempt may already have been submitted.

## Multi-tenant isolation
Every organization-owned row must be scoped by organization ID. Device credentials must only access the registered device and its organization. Enforce authorization in the service layer and preferably PostgreSQL row-level security for sensitive deployments.

## Production boundary
Deploy the Gateway on a separate host/subdomain/database. ERP integration remains disabled by default and uses an explicit API adapter. Never share ERP database credentials.
