# ERP Android Communication Gateway — Starter Repository

This repository contains an implementation starter based on the approved architecture. It is **not a production-ready APK or deployed backend**. The Android and NestJS projects provide foundational scaffolding, contracts, and a database design; telecom execution, production authentication, FCM, migrations, and device-specific compatibility testing remain to be implemented.

## Safety boundary
- This project is separate from the existing ERP.
- It does not connect to or modify the ERP production database.
- ERP integration is optional and disabled by default.
- Never put ERP administrator credentials in the Android app.
- Test SMS/calls only with numbers you control and with explicit user consent.

## Repository layout
- `android/` — Kotlin/Jetpack Compose Android starter
- `backend/` — NestJS API starter
- `database/` — PostgreSQL schema draft
- `contracts/` — OpenAPI contract draft
- `docs/` — architecture, permissions, deployment and test plan

## Prerequisites
- Android Studio with a current stable Android SDK
- JDK compatible with the selected Android Gradle Plugin
- Node.js LTS and npm
- PostgreSQL 15+
- Firebase project only if push notifications are enabled

## Build status
The Android project is a scaffold and may require Gradle/plugin version alignment with the installed Android Studio. It does not yet perform real SMS or calls. The backend is a minimal NestJS scaffold and does not yet implement production authentication, command claiming, or telecom event processing.

## First safe milestone
1. Build and run the Android app without granting SMS/call permissions.
2. Run the backend locally.
3. Apply the database schema to a dedicated development database.
4. Implement device pairing and authenticated heartbeat.
5. Add SMS features only after permission/role feasibility is validated on target devices.
6. Keep production ERP integration disabled until sandbox tests pass.
