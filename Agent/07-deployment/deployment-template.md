# [App name] — Deployment

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Draft / Active |
| Last updated | [YYYY-MM-DD] |
| App version | [from pubspec.yaml] |
| Android application ID | [from android/] |
| Apple bundle ID | [from Xcode / ios / macos] |
| Firebase project | `[firebase-project-id]` |
| Default channel | [Local debug / Firestore rules / Play internal / TestFlight / DMG] |

> **Location:** `Document/07-deployment/DEPLOYMENT.md` — not repo root.

---

## 1. Overview

Build → sign → deploy for **[app name]** (Flutter at repo root): Android (APK/AAB), web, Firebase (Firestore rules when configured), and Apple (IPA, macOS `.app`/`.dmg`). iOS/macOS require macOS + Xcode or CI (`apple-release.yml`).

**Inputs:** `Document/05-validation/VALIDATION_REPORT.md`, `Document/06-automated-testing/REGRESSION.md`, `Document/02-prd-to-architecture/ARCHITECTURE.md`.

## 2. Pre-deploy checklist

| Step | Status | Last run |
|------|--------|----------|
| Validation Pass (`05-validation`) | | |
| `flutter test` green (`06`) | | |
| REGRESSION.md green (production) | | |
| Journey model current (09A, weekly optional) | | |
| Behavioral flow test Pass (09B, weekly optional) | | |
| APPLICATION_HEALTH_REPORT (12, optional) | | |
| Android release build Pass | | |
| Apple release build Pass | | |
| Android signing configured | | |
| Apple signing configured | | |

## 3. Build configuration

| Setting | Value |
|---------|-------|
| Flutter app | Repo root (`lib/`, `pubspec.yaml`) |
| Version source | `pubspec.yaml` `version: x.y.z+build` |
| Android minSdk | [from android/] |
| Apple bundle ID | [from project] |

### 3.0 Full deploy (agent 07 default)

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1"
```

Runs: `flutter test` → Android debug build + install → Firestore rules (if configured and changed/pending). **Apple is not included** unless you pass **`-IncludeApple`** or run **`run 07 apple`**.

### 3.1 Android commands

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/build-release.ps1" -Variant AppBundle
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

Rules deploy on **`run 07`** only when **agent 04 marked pending**, **file hash changed**, or **first deploy**. State: `firestore-rules-state.json` in this folder.

```powershell
firebase deploy --only firestore:rules --project [firebase-project-id]
```

Force unchanged rules: `run-deployment.ps1 -ForceFirestoreRulesDeploy`.

Skip this section if `firebase.json` is not present.

### 3.5 Apple commands (macOS or CI)

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/trigger-apple-ci.ps1" -Target all -Wait
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/build-apple.ps1" -Target All
```

```bash
bash Agent/07-deployment/scripts/build-apple.sh ipa
bash Agent/07-deployment/scripts/build-apple.sh macos-dmg
```

### 3.6 Apple artifacts

| Artifact | Path |
|----------|------|
| iOS IPA | `build/ios/ipa/*.ipa` |
| macOS app | `build/macos/Build/Products/Release/[app-name].app` |
| macOS DMG | `build/macos/installer/[app-name]-macos.dmg` |

## 4. Release log

| versionName | build | Date | Platform | Channel | Notes | Artifact |
|-------------|-------|------|----------|---------|-------|----------|
| 1.0.0 | 1 | | Android | local debug | | `app-debug.apk` |

## 5. Deploy channels

### 5.1 Android — local debug

| Item | Value |
|------|-------|
| Command | `flutter install --debug -d <deviceId>` |
| Audience | Developer device |

### 5.2 Firebase — Firestore rules

| Item | Value |
|------|-------|
| Command | `firebase deploy --only firestore:rules --project [firebase-project-id]` |
| Audience | Production backend |

### 5.3 Android — Play internal / production

| Item | Value |
|------|-------|
| Command | Upload signed AAB |
| Audience | Testers / public |

### 5.4 Apple — TestFlight

| Item | Value |
|------|-------|
| Command | Upload IPA via Transporter or CI |
| Audience | iOS beta testers |

### 5.5 Apple — macOS DMG

| Item | Value |
|------|-------|
| Command | Share `[app-name]-macos.dmg` |
| Audience | Mac beta |

## 6. CI/CD

| Workflow | File | Runner |
|----------|------|--------|
| CI | `.github/workflows/ci.yml` | ubuntu-latest |
| Android Release | `.github/workflows/android-release.yml` | ubuntu-latest |
| Apple Release | `.github/workflows/apple-release.yml` | macos-latest |

### 6.1 Secrets — Android

| Secret | Purpose |
|--------|---------|
| `RELEASE_STORE_FILE` (base64) | Keystore JKS |
| `RELEASE_STORE_PASSWORD` | Keystore password |
| `RELEASE_KEY_ALIAS` | Key alias |
| `RELEASE_KEY_PASSWORD` | Key password |

### 6.2 Secrets — Apple

| Secret | Purpose |
|--------|---------|
| `APPLE_CERTIFICATE_BASE64` | Distribution .p12 |
| `APPLE_CERTIFICATE_PASSWORD` | .p12 password |
| `APPLE_PROVISIONING_PROFILE_BASE64` | iOS profile |
| `APPLE_DEVELOPER_TEAM_ID` | Team ID |
| `APPLE_DEVELOPER_APP_ID` | [bundle ID] |

## 7. Signing setup

| Item | Configured |
|------|------------|
| Android release keystore | |
| `keystore.properties.example` | Yes |
| `apple-signing.env.example` | Yes |
| iOS `GoogleService-Info.plist` | [Not in repo / configured] |

## 8. Troubleshooting

| Issue | Fix |
|-------|-----|
| Apple build on Windows | Mac or `gh workflow run apple-release.yml` |
| Android signing failed | `RELEASE_*` in `local.properties` |
| Tests failed pre-deploy | `run 06` |
| Validation Fail | `run 05` |
| Behavioral flow test Fail | `run 09b` (when aligned) |
| Firebase project unknown | Set §1 + `.firebaserc` or `-FirebaseProject` |

## 9. Last deployment run

| Field | Value |
|-------|-------|
| Run ID | DEP-[YYYYMMDD]-[nn] |
| Platform | Android / iOS / macOS / Firebase / Web |
| Build result | |
| Deploy result | |
| Artifact | |
| Gates waived | |
| Next | Optional: `run 08` — `Document/08-feedback-iteration/`, inputs in `Document/Feedback/` |
