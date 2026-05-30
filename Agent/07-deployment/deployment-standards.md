# Deployment standards (agent 07)

## Document paths

| Artifact | Path |
|----------|------|
| Deployment record | `Document/07-deployment/DEPLOYMENT.md` |
| Validation gate | `Document/05-validation/VALIDATION_REPORT.md` |
| Regression | `Document/06-automated-testing/REGRESSION.md` |
| Test plans | `Document/06-automated-testing/TEST_PLAN-<basename>.md` |
| Architecture | `Document/02-prd-to-architecture/ARCHITECTURE.md` |
| Execution plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` |
| Behavioral flow testing | `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` (weekly **09B**, optional for deploy) |
| Journey model | `Document/09a-behavioral-flow-modeling/` (weekly **09A**, optional for deploy) |
| Portfolio health | `Document/12-doc-consolidation-health/APPLICATION_HEALTH_REPORT.md` (optional) |

Agent **07** is the only writer of `Document/07-deployment/`. Agent **08** writes `Document/08-feedback-iteration/` (see agent 08 skill). Agents **09–11** may still reference legacy root paths until aligned.

## Pre-deploy gates (mandatory)

| Gate | Source | Required |
|------|--------|----------|
| Validation | `Document/05-validation/VALIDATION_REPORT.md` | Pass or Pass with warnings (zero Critical) — **store track** |
| Unit/widget tests | `flutter test` at repo root | Green — agent **06** |
| Regression | `Document/06-automated-testing/REGRESSION.md` | Green before production track |
| Behavioral flow testing | `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | **Optional** for deploy — weekly **`run 09b`**; user may require Pass for store |
| Journey model | `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md` | **Optional** for deploy — weekly **`run 09a`** |
| Portfolio health | `APPLICATION_HEALTH_REPORT.md` | Recommended before store; not blocking for local debug |
| Build | Flutter / Firebase CLI | Platform artifact builds succeed |

Do not deploy to **store** on validation **Fail** or failing `flutter test`.

Routine **local debug** and **Firestore rules** deploy: agents **09B**, **09A**, and **12** may be waived with warning in `DEPLOYMENT.md` §9. **Store upload:** validation + tests + regression mandatory; **09B**/**09A** only if the user explicitly gates release on them.

## Project configuration (no hardcoded sample app)

On first **`run 07`**, fill `DEPLOYMENT.md` §1 from:

| Field | Source |
|-------|--------|
| App display name | `pubspec.yaml` `name:` |
| Android application ID | `android/app/build.gradle` / manifest |
| Apple bundle ID | Xcode / `ios/Runner` / `macos/Runner` |
| Firebase project ID | `ARCHITECTURE.md`, `.firebaserc`, or user input |

Scripts resolve Firebase project in order: `-FirebaseProject` param → `DEPLOYMENT.md` §1 → `.firebaserc` `projects.default` → `FIREBASE_PROJECT` env.

macOS release `.app` path: `build/macos/Build/Products/Release/<pubspec-name>.app` (auto-detect single `.app` if name differs).

## Platform matrix

| Platform | Build host | Primary outputs | Local script |
|----------|------------|-----------------|--------------|
| **Android** | Windows, macOS, Linux | APK, AAB | `build-release.ps1` |
| **Web** | Windows, macOS, Linux | `build/web/` | `flutter build web` |
| **Firebase** | Any (Firebase CLI) | Firestore rules | `firebase deploy --only firestore:rules` |
| **iOS** | **macOS only** (+ Xcode) | `.ipa` | `build-apple.ps1` / `build-apple.sh` |
| **macOS** | **macOS only** (+ Xcode) | `.app`, optional `.dmg` | `build-apple.ps1` / `package-macos-dmg.sh` |

**Windows developers:** Android and web build locally. **Apple is opt-in** — not part of default `run 07`. When requested: trigger `apple-release.yml` via `trigger-apple-ci.ps1` (`gh` CLI) or use a Mac with Xcode.

## Firestore rules — deploy only when needed (default)

| File | Role |
|------|------|
| `Document/07-deployment/firestore-rules-state.json` | Pending flag + last deployed hash |
| `Agent/07-deployment/scripts/mark-firestore-rules-pending.ps1` | Agent **04** runs after editing rules |
| `Agent/07-deployment/scripts/firestore-rules-state.ps1` | Shared logic for **04** / **07** |

**Agent 07 deploys** when: `pendingDeploy` from **04**, rules **hash changed**, or **never deployed**. Otherwise skips with `skipped (unchanged since last deploy)`.

**Agent 04** must run `mark-firestore-rules-pending.ps1` (with `-TaskId` when known) after changing `firestore.rules` or `firebase.json`.

Override: `run-deployment.ps1 -ForceFirestoreRulesDeploy`.

## Full deploy orchestrator

Default agent 07 command:

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1"
```

| Leg | Default `run 07` | When Apple requested |
|-----|------------------|----------------------|
| Tests | `flutter test` | same |
| Android | `build-release.ps1` + optional `flutter install --debug` | same |
| Firebase | rules **only if pending / changed / first time** | same |
| Apple | **skipped** | `trigger-apple-ci.ps1` (Windows) or `build-apple.ps1` (Mac) |

Apple on full deploy: add **`-IncludeApple`** or **`run 07 apple`** (`-Scope AppleOnly`).

## Android build artifacts

| Variant | Command | Output |
|---------|---------|--------|
| Debug APK | `flutter build apk --debug` | `build/app/outputs/flutter-apk/app-debug.apk` |
| Release APK | `flutter build apk --release` | `build/app/outputs/flutter-apk/app-release.apk` |
| Release AAB (Play) | `flutter build appbundle --release` | `build/app/outputs/bundle/release/app-release.aab` |

Prefer **AAB** for Google Play; APK for sideload / Firebase App Distribution.

## Apple build artifacts

| Target | Command | Output |
|--------|---------|--------|
| iOS (unsigned) | `flutter build ios --release --no-codesign` | `build/ios/iphoneos/Runner.app` |
| iOS IPA | `flutter build ipa --release` | `build/ios/ipa/*.ipa` |
| macOS app | `flutter build macos --release` | `build/macos/Build/Products/Release/*.app` |
| macOS installer | `package-macos-dmg.sh` | `build/macos/installer/<app-name>-macos.dmg` |

Version from `pubspec.yaml` (`version: x.y.z+build`).

**iOS note:** `GoogleService-Info.plist` may not be in the repo; configure Firebase iOS app + plist before TestFlight.

## Versioning

Single source: `pubspec.yaml` at repo root:

```yaml
version: 1.0.0+1   # versionName+versionCode (Android) / CFBundleVersion (iOS)
```

Document each release in `Document/07-deployment/DEPLOYMENT.md` §4 release log (all platforms).

## Signing

### Android (release)

| Item | Location | Never commit |
|------|----------|--------------|
| Keystore file | `keystore/` (gitignored) | — |
| Store password | `local.properties` or env | passwords |
| Key alias / password | `local.properties` or env | passwords |

See `keystore.properties.example`. Release signing in `android/app/build.gradle` must be configured per project.

### Apple (iOS + macOS)

| Item | Location | Never commit |
|------|----------|--------------|
| Team ID, export method | `apple-signing.env` (gitignored) | — |
| Distribution certificate (.p12) | Keychain (Mac) or CI secret | cert + password |
| Provisioning profile | Xcode / CI secret | `.mobileprovision` |

See `apple-signing.env.example`.

**First-time Mac setup:** open `ios/Runner.xcworkspace` in Xcode → Signing & Capabilities → select Team; repeat for macOS target.

## Deploy channels

### Android

| Channel | Tool | Use case |
|---------|------|----------|
| **Local device** | `flutter install --debug` / `deploy-local-debug.ps1` | Dev |
| **Firebase App Distribution** | `firebase appdistribution:distribute` | Internal testers |
| **Play Console — internal** | Upload AAB | Closed test |
| **Play Console — production** | Manual promote | Public release |

### Firebase

| Channel | Tool | Use case |
|---------|------|----------|
| **Firestore rules** | `firebase deploy --only firestore:rules --project <id>` | Backend security |
| **Hosting (web)** | `firebase deploy --only hosting` | When hosting configured |

### Apple

| Channel | Tool | Use case |
|---------|------|----------|
| **Local iOS device** | Xcode / `flutter run` on Mac | Dev |
| **TestFlight** | `flutter build ipa` → Transporter | iOS beta |
| **App Store** | App Store Connect | iOS production |
| **macOS direct** | `.dmg` sideload | Mac beta |
| **Mac App Store** | Xcode archive + upload | Mac production |

Default solo path: **local debug** (Android) + **TestFlight** (iOS, when ready).

## CI/CD (GitHub Actions)

| Workflow | Runner | Artifacts |
|----------|--------|-----------|
| `ci.yml` | `ubuntu-latest` | analyze + test |
| `android-release.yml` | `ubuntu-latest` | AAB / APK |
| `apple-release.yml` | `macos-latest` | IPA, `.app`, `.dmg` |

Triggers: `workflow_dispatch`, tag `v*`.

## Environment variables / secrets

See `DEPLOYMENT.md` §6 and `keystore.properties.example` / `apple-signing.env.example`.

## Rollback

- **Play:** promote previous release in Play Console
- **Firestore:** redeploy previous `firestore.rules` from git tag
- **TestFlight:** expire build / upload previous IPA from CI artifacts
- Document rollback in `DEPLOYMENT.md` §4

## What agent 07 does not do

- Create App Store / Play listing copy and screenshots (unless user asks)
- Store Apple certificates or passwords in repo
- Build iOS/macOS on Windows/Linux without Mac/CI
- Deploy to store without green pre-flight gates
- Modify `lib/` or `test/` (deployment and docs only)
