# AI Agent Guide

## Purpose

This guide tells coding agents how to work safely and efficiently in ND Gateway. [AGENTS.md](../AGENTS.md) is mandatory and takes precedence.

## Source-of-truth order

When information conflicts, do not silently choose. Investigate and report the conflict. Use this order:

1. Explicit owner-approved decisions in [DECISIONS.md](DECISIONS.md).
2. Current code and tests for what is actually implemented.
3. [ARCHITECTURE.md](ARCHITECTURE.md), [SECURITY_MODEL.md](SECURITY_MODEL.md), and domain specifications.
4. [IMPLEMENTATION_ROADMAP.md](IMPLEMENTATION_ROADMAP.md) and [TODO.md](../TODO.md) for planned work.
5. README summaries.

A plan or API draft is not evidence that a feature exists. Mark draft, planned, implemented, and verified states accurately.

## Repository map

- `android/`: Android app, Gradle configuration, manifest, Kotlin sources.
- `backend/`: NestJS API and TypeScript sources.
- `contracts/openapi.yaml`: draft HTTP API contract.
- `database/schema.sql`: initial PostgreSQL schema draft.
- `docs/`: architecture, permissions, security, deployment, testing, decisions, and workflows.
- `TODO.md`: prioritized backlog.
- `CHANGELOG.md`: meaningful project history.

Before changing a path, inspect the current tree. Do not assume a file exists just because it is listed in a plan.

## Work loop

### Before implementation
- Inspect `git status --short` and `git diff`; preserve all pre-existing user changes.
- Read only the docs relevant to the task.
- Trace the existing flow end to end before modifying it.
- Identify API, database, Android permission, security, and documentation impact.
- Check Android API-level restrictions and relevant Play/platform policy when working with telephony.
- Break large work into vertical slices with testable acceptance criteria.

### During implementation
- Keep changes small and reversible.
- Prefer explicit interfaces and typed DTOs.
- Keep secrets out of source and logs.
- Use mock/fake telecom adapters for automated tests; never trigger real calls or SMS in CI.
- Make command processing safe under duplicate delivery, concurrent polling, app restart, network loss, and server restart.
- Treat FCM delivery as non-guaranteed; the API queue must remain durable.
- Use subscription IDs and re-discover SIM capabilities when subscriptions change.
- Handle denied/revoked permissions and unavailable SIMs as normal states, not crashes.
- Keep the user-facing app honest about pending, submitted, delivered, failed, and unknown outcomes.

### After implementation
- Run relevant tests/builds and inspect the diff.
- Update contract/schema/docs when behavior changes.
- Update TODO status and add a concise CHANGELOG entry.
- Record newly approved or unresolved decisions in DECISIONS.md.
- Report exact verification evidence and remaining limitations.

## Cross-layer change checklist

For a feature spanning Android and backend, check all applicable layers:

- [ ] Android UI and permission/role handling
- [ ] Android service/worker lifecycle and local persistence
- [ ] API route, DTO validation, authentication, authorization
- [ ] Database constraints, indexes, migrations, retention
- [ ] Command/event state transitions and idempotency
- [ ] OpenAPI contract
- [ ] Unit/integration/device tests
- [ ] Security/privacy implications
- [ ] Deployment/configuration/monitoring
- [ ] TODO and CHANGELOG

Do not tick an item that was not actually addressed.

## Suggested implementation order

Follow [IMPLEMENTATION_ROADMAP.md](IMPLEMENTATION_ROADMAP.md). Do not jump to unrestricted SMS inbox access or automated telecom actions before device identity, authorization, auditability, policy feasibility, and recovery behavior are in place.

## Task report format

Keep the final report concise and evidence-based:

1. **Result:** completed / partial / blocked.
2. **Changes:** key files and behavior.
3. **Verification:** exact commands and pass/fail outcomes.
4. **Remaining:** limitations, risks, and next TODO items.
5. **Safety:** confirm no live ERP systems or credentials were accessed or changed.
