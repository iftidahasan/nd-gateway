# Local Development Guide

This guide describes the repository layout and baseline commands. Verify actual scripts and Gradle tasks before relying on them; the starter scaffold may need dependency/version alignment.

## Prerequisites

- Git
- Node.js LTS and npm
- JDK version compatible with the Android Gradle Plugin configured in `android/`
- Android Studio and Android SDK
- PostgreSQL for backend integration work
- Optional Android physical device with test SIMs for telephony work

Do not use production ERP credentials or data.

## Backend

```bash
cd backend
cp .env.example .env
npm install
npm run build
npm test
npm run start:dev
```

The current backend is a minimal NestJS scaffold. Confirm that environment variables, modules, tests, and scripts exist before assuming these commands provide a complete service. Never commit `.env`.

## Android

Open the `android/` directory in Android Studio and allow Gradle sync. From a shell:

```bash
cd android
./gradlew tasks
./gradlew test
./gradlew lint
./gradlew assembleDebug
```

Some tasks may not yet be configured. Report missing tasks or build blockers instead of claiming success. Do not add sensitive telephony permissions just to make a demo work.

## Database and API

- `database/schema.sql` is an initial draft, not a production migration history.
- Apply it only to a disposable local development database.
- Never point a local command at the live ERP database.
- `contracts/openapi.yaml` is a draft. Validate it after every API change and keep DTOs/controllers/tests aligned.
- Use synthetic test data and controlled test phone numbers.

## Physical-device testing

Record at minimum:
- Manufacturer and exact model.
- Android version and API level.
- Build fingerprint where useful.
- SIM carrier, active subscription IDs, and available SIM slots.
- Default SMS/Phone app role state.
- Permission grant/denial behavior.
- Wi-Fi/mobile data transitions.
- Screen-off, Doze, app process death, force-stop, and reboot behavior.

Emulator tests do not prove real SIM, carrier, dual-SIM, or OEM background behavior.

## Before submitting a change

```bash
git status --short
git diff --check
git diff
```

Run component tests/builds described in [AGENTS.md](../AGENTS.md), update [TODO.md](../TODO.md), [CHANGELOG.md](../CHANGELOG.md), and affected docs. Never commit or push unless the owner explicitly asks.
