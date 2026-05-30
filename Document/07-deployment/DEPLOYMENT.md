# Color the Blocks — Deployment

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Active |
| Last updated | 2026-05-30 |
| App version | 1.0.0+1 |
| Android application ID | com.example.color_the_block |
| Apple bundle ID | com.example.colorTheBlock |
| Firebase project | N/A (no firebase.json) |
| Default channel | Local debug (Android) |

> **Location:** `Document/07-deployment/DEPLOYMENT.md` — not repo root.

---

## 1. Overview

Build → sign → deploy for **Color the Blocks** (Flutter at repo root): Android debug APK for local device testing. No Firebase backend configured. Apple builds are opt-in (`run 07 apple`).

**Inputs:** `Document/02-prd-to-architecture/ARCHITECTURE.md`, optional `05-validation` / `06-automated-testing` for store track.

## 2. Pre-deploy checklist

| Step | Status | Last run |
|------|--------|----------|
| Validation Pass (`05-validation`) | Waived (local debug) | 2026-05-30 |
| `flutter test` green (`06`) | Pass | 2026-05-30 |
| REGRESSION.md green (production) | N/A — not run | |
| Journey model current (09A, weekly optional) | N/A | |
| Behavioral flow test Pass (09B, weekly optional) | N/A | |
| APPLICATION_HEALTH_REPORT (12, optional) | N/A | |
| Android release build Pass | Debug APK | 2026-05-30 |
| Apple release build Pass | Skipped (opt-in) | |
| Android signing configured | Debug only | |
| Apple signing configured | N/A | |

## 3. Build configuration

| Setting | Value |
|---------|-------|
| Flutter app | Repo root (`lib/`, `pubspec.yaml`) |
| Version source | `pubspec.yaml` `version: 1.0.0+1` |
| Android minSdk | Flutter default (from `flutter.minSdkVersion`) |
| Apple bundle ID | com.example.colorTheBlock |

### 3.0 Full deploy (agent 07 default)

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1"
```

Runs: `flutter test` → Android debug build + install → Firestore rules (skipped — no `firebase.json`). **Apple is not included** unless you pass **`-IncludeApple`** or run **`run 07 apple`**.

### 3.1 Android commands

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/build-release.ps1" -Variant DebugApk
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/deploy-local-debug.ps1"
```

### 3.2 Android artifacts

| Artifact | Path |
|----------|------|
| Debug APK | `build/app/outputs/flutter-apk/app-debug.apk` |
| Release AAB | `build/app/outputs/bundle/release/app-release.aab` |
| Release APK | `build/app/outputs/flutter-apk/app-release.apk` |

### 3.3 Web

```powershell
flutter build web
```

| Artifact | Path |
|----------|------|
| Web build | `build/web/` |

### 3.4 Firebase

Not configured — no `firebase.json` in repo. Skip Firestore rules deploy until Firebase is added.

### 3.5 Apple commands (macOS or CI)

Opt-in only. See `Agent/07-deployment/deployment-standards.md`.

## 4. Release log

| versionName | build | Date | Platform | Channel | Notes | Artifact |
|-------------|-------|------|----------|---------|-------|----------|
| 1.0.0 | 1 | 2026-05-30 | Android | local debug | Agent 07 first run | `app-debug.apk` |

## 5. Deploy channels

### 5.1 Android — local debug

| Item | Value |
|------|-------|
| Command | `flutter install --debug -d <deviceId>` |
| Audience | Developer device |

### 5.2 Firebase — Firestore rules

Not applicable until `firebase.json` is added.

## 6. CI/CD

Not configured for this project yet.

## 7. Signing setup

| Item | Configured |
|------|------------|
| Android release keystore | No — debug builds only |
| `keystore.properties.example` | Yes (Agent kit) |
| `apple-signing.env.example` | Yes (Agent kit) |
| iOS `GoogleService-Info.plist` | Not configured |

## 8. Troubleshooting

| Issue | Fix |
|-------|-----|
| `flutter install` failed | Connect Android device with USB debugging, or use APK at `build/app/outputs/flutter-apk/app-debug.apk` |
| Tests failed pre-deploy | Fix tests or run `run 06` |
| Validation Fail (store) | Run `run 05` before Play/TestFlight upload |

## 9. Last deployment run

| Field | Value |
|-------|-------|
| Run ID | DEP-20260530-01 |
| Platform | Android (debug) |
| Build result | Pass — `flutter build apk --debug` |
| Deploy result | Pass — installed to SM A235F |
| Artifact | `build/app/outputs/flutter-apk/app-debug.apk` |
| Gates waived | Validation (05), REGRESSION (06), 09A/09B, 12 — local debug track |
| Firebase | Skipped — no `firebase.json` |
| Apple | Skipped — opt-in (`run 07 apple`) |
| Next | Optional: `run 08` after release feedback in `Document/Feedback/` |
