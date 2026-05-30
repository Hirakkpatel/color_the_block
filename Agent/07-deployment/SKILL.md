---
name: deployment
description: >-
  Agent 07 — build and deploy Flutter apps (Android, web, Firebase rules, Apple
  via Mac or CI). Use run 07, 07, agent 07, deploy, run 06 to 07, or scoped
  platform requests. Writes Document/07-deployment/DEPLOYMENT.md; reads gates
  from Document/05, 06, optional 09/12. Canonical kit in Agent/07-deployment/.
---

# Deployment agent (07)

**Build → sign → deploy** after quality gates pass. Supports **Android**, **web**, **Firebase** (when configured), and **Apple** (iOS + macOS on Mac or GitHub Actions).

Canonical skill: `Agent/07-deployment/`. Cursor stub: `.cursor/skills/deployment/`.

## Repository layout

| Path | Contents |
|------|----------|
| Repo root | Flutter app (`lib/`, `android/`, `ios/`, `macos/`, `web/`, `pubspec.yaml`) |
| `Document/05-validation/VALIDATION_REPORT.md` | Pre-deploy gate (store track) |
| `Document/06-automated-testing/REGRESSION.md` | Regression status + commands |
| `Document/06-automated-testing/TEST_PLAN-<basename>.md` | Per-PRD test coverage (reference) |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Optional — epic **Done** check |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Stack, Firebase project ID, bundle IDs |
| `Document/12-doc-consolidation-health/APPLICATION_HEALTH_REPORT.md` | Optional — portfolio gate before store |
| `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | Optional — weekly agent 09b |
| `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md` | Optional — weekly agent 09bA |
| **`Document/07-deployment/DEPLOYMENT.md`** | **Output** — config, release log, last run |
| [deployment-standards.md](deployment-standards.md) | Gates, signing, channels |
| [deployment-template.md](deployment-template.md) | `DEPLOYMENT.md` structure |
| `Agent/07-deployment/scripts/` | `run-deployment.ps1`, platform scripts |

Create `Document/07-deployment/` if missing.

If `pubspec.yaml` / `lib/` are missing, scaffold **docs, workflows, and signing templates only**; report blocked until **`run 04`**.

## Invocation

Trigger phrases: **`run 07`**, **`07`**, **`agent 07`**, **`deploy`**, **`build and deploy`**.

| User says | Action |
|-----------|--------|
| `run 07` / “Deploy” | **Android** + **Firebase** (if configured); **no Apple** unless you ask |
| `run 07 apple` / `run 07 with apple` | Apple leg (`-Scope AppleOnly` or `-IncludeApple`) |
| `run 06 to 07` | Continue from agent 06 in same session |
| `run 07 android` | `run-deployment.ps1 -Scope AndroidOnly` |
| `run 07 firestore` | `-Scope FirestoreOnly` (still skips if unchanged unless forced) |
| “force deploy rules” | `-ForceFirestoreRulesDeploy` |
| “Setup CI deployment” | Workflows + `DEPLOYMENT.md` |

Do **not** require skill name `deployment`.

**Default `run 07`** (full scope, no Apple flag):

| Leg | Included? |
|-----|-----------|
| Android | **Yes** — debug APK + optional install |
| Firebase | **Yes** if configured — rules only when pending/changed |
| Apple | **No** — opt-in only |

**When user asks for Apple** (`run 07 apple`, `-IncludeApple`, or `-Scope AppleOnly`):

| Leg | Windows | macOS |
|-----|---------|-------|
| Apple | **GitHub Actions** via `trigger-apple-ci.ps1` | Local `build-apple.ps1` |

Use `-WaitForAppleCi` when triggering CI from Windows.

## Inputs (read only)

| Location | Use |
|----------|-----|
| `VALIDATION_REPORT.md` | Verdict — **Fail** blocks store track |
| `REGRESSION.md` | Suite green before production |
| `ARCHITECTURE.md` | Firebase project, hosting, backend deploy |
| `ACTIVE.md` + `PRD-*.md` | Release scope / version notes (optional) |
| `EXECUTION_PLAN.md` | V1 / epic completion (optional) |
| `firebase.json`, `firestore.rules` | Firestore rules deploy (if present) |
| `pubspec.yaml` | `version: x.y.z+build`, app `name` |
| `android/app/build.gradle` / manifests | Application ID |
| [keystore.properties.example](keystore.properties.example) | Android signing template |
| [apple-signing.env.example](apple-signing.env.example) | Apple signing template |

**Project IDs and bundle IDs** come from **`ARCHITECTURE.md`**, native project files, and **`DEPLOYMENT.md` §1** — never hardcode a sample app name in commands. Scripts resolve Firebase project from `DEPLOYMENT.md`, `.firebaserc`, or `FIREBASE_PROJECT` env.

## Outputs

| Output | Location |
|--------|----------|
| **`DEPLOYMENT.md`** | **`Document/07-deployment/DEPLOYMENT.md`** |
| CI workflows | `.github/workflows/android-release.yml`, `apple-release.yml` (when setting up CI) |
| Build artifacts | Under `build/` per [deployment-standards.md](deployment-standards.md) |
| Run record | `DEPLOYMENT.md` §9 (Run ID `DEP-YYYYMMDD-nn`) |

Do **not** write `DEPLOYMENT.md` at repo root.

## Workflow

```
- [ ] Step 1: Pre-flight gates
- [ ] Step 2: Verify/update version in pubspec.yaml
- [ ] Step 3: Configure signing (Android + Apple as needed)
- [ ] Step 4: Run run-deployment.ps1 (or scoped script)
- [ ] Step 5: Deploy to target channel
- [ ] Step 6: Record release in Document/07-deployment/DEPLOYMENT.md
- [ ] Step 7: Report outcome
- [ ] Step 8: Suggest agent 08 (opt-in)
```

### Step 1: Pre-flight gates

| Gate | Source | Store track |
|------|--------|-------------|
| Validation | `Document/05-validation/VALIDATION_REPORT.md` | **Stop** on Fail |
| Tests | `flutter test` at repo root | **Stop** on failure — **`run 06`** |
| Regression | `Document/06-automated-testing/REGRESSION.md` | Green before production |
| Behavioral flow testing | `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | **Optional** — recommend weekly **`run 09b`**; user may **Stop** on Fail for store if they gate release on it |
| App code | `pubspec.yaml` + `lib/` | **Stop** — **`run 04`** |
| Portfolio health | `Document/12-doc-consolidation-health/APPLICATION_HEALTH_REPORT.md` | Recommended before store; optional |

**Local debug / Firestore-only:** validation and runtime reports may be waived with a documented warning in §9. **Store / TestFlight / Play:** gates are mandatory.

### Step 2: Versioning

- Read `version: x.y.z+build` from `pubspec.yaml`.
- Increment **build number** (+N) for every store/distribution upload.
- Bump semver (x.y.z) per user release notes or PRD.

### Step 3: Signing

**Android:** `keystore.properties.example` → `local.properties` (gitignored). CI: GitHub secrets per deployment-standards.

**Apple:** `apple-signing.env.example` → `apple-signing.env` on Mac, or Xcode automatic signing for dev. CI: `APPLE_*` secrets for `apple-release.yml`.

If release signing is not configured, build **debug** for local verify only, or stop with setup instructions.

### Step 4: Build (orchestrated)

**Primary entry:**

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1"
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1"
# Apple (opt-in):
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1" -Scope AppleOnly -WaitForAppleCi
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1" -IncludeApple -WaitForAppleCi
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/run-deployment.ps1" -Scope AndroidOnly
```

| Parameter | Default | Purpose |
|-----------|---------|---------|
| `-Scope` | `Full` | `Full` \| `AndroidOnly` \| `AppleOnly` \| `FirestoreOnly` |
| `-IncludeApple` | off | Add Apple leg to `Full` deploy |
| `-AndroidVariant` | `DebugApk` | `DebugApk` \| `Apk` \| `AppBundle` |
| `-AppleTarget` | `All` | iOS (no codesign) + macOS DMG on Mac/CI |
| `-WaitForAppleCi` | off | Poll GitHub Actions; artifacts → `build/ci-apple/` |
| `-FirebaseProject` | auto | Override Firebase project ID |
| `-ForceFirestoreRulesDeploy` | off | Publish rules even if unchanged |
| `-DeviceId` | auto | Android device for `flutter install` |

**Web:** `flutter build web` → `build/web/`.

**Firebase (default):** Deploy rules **only when**:

| Trigger | Deploy? |
|---------|---------|
| Agent **04** marked pending (`firestore-rules-state.json`) | **Yes** |
| Rules file hash ≠ `lastDeployedHash` | **Yes** |
| Never deployed before | **Yes** |
| Unchanged and not pending | **No** (skip) |
| `-ForceFirestoreRulesDeploy` on script | **Yes** (override) |

State file: **`Document/07-deployment/firestore-rules-state.json`**. Agent **04** runs `mark-firestore-rules-pending.ps1` after editing rules.

Command when deploy runs: `firebase deploy --only firestore:rules --project <id>`.

**Apple:** see [deployment-standards.md](deployment-standards.md) § Apple artifacts. macOS `.app` name follows `pubspec.yaml` `name:` (e.g. `agent_flow.app`).

### Step 5: Deploy

| Platform | Channel | Notes |
|----------|---------|-------|
| Android | Local debug | `deploy-local-debug.ps1` or `flutter install --debug` |
| Android | Play / App Distribution | Signed AAB/APK per standards |
| Firebase | Firestore rules | Only if `firebase.json` exists |
| Web | Hosting | `firebase deploy --only hosting` when configured |
| iOS | TestFlight | IPA via Transporter or CI |
| macOS | DMG / direct | Share installer; notarize if Developer ID set |

Use channel from user request or `DEPLOYMENT.md` §5 default. **Do not** publish to production without explicit user approval.

### Step 6: CI/CD

When user asks for CI setup, add or update workflows under `.github/workflows/` and document secrets in `DEPLOYMENT.md` §6.

### Step 7: Document & report

Update **`Document/07-deployment/DEPLOYMENT.md`** from [deployment-template.md](deployment-template.md): §1 project IDs, §4 release log, §9 last run.

Tell the user: build success/failure, artifact paths, channel, version, next steps.

### Step 8: Next agents (opt-in)

After successful deploy, note in §9: schedule agent **08** after ~7 days or when **`Document/Feedback/`** has inputs. **Default: stop** — do not auto-run **08** (user may say **`run 07 to 08`**).

## What not to do

- Do not deploy on validation **Fail** or failing Must tests (store track)
- Do not commit keystores, Apple certs, passwords, or store API keys
- Do not run the **Apple leg** on default `run 07` unless the user asked for Apple
- Do not claim iOS/macOS builds run natively on Windows without Mac/CI
- Do not publish to production track without explicit user approval
- Do not skip build number increment for store uploads
- Do not write `DEPLOYMENT.md` at repo root
- Do not run git commit unless the user asks

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 5 | `05-validation` | `VALIDATION_REPORT.md` |
| 6 | `06-automated-testing` | `TEST_PLAN-*.md`, `REGRESSION.md`, `test/` |
| 12 | `12-doc-consolidation-health` | Optional merged docs + health (not required before 07) |
| 9A | `09a-behavioral-flow-modeling` | Weekly journey model (independent) |
| 9B | `09b-behavioral-flow-testing` | Weekly device QA (independent) |
| 7 | **This agent** | `Document/07-deployment/DEPLOYMENT.md` + artifacts |
| 8 | `08-feedback-iteration` | Feedback loop (opt-in) |

## Example invocations

- “`run 07` — debug install on Android and deploy Firestore rules”
- “`run 07 apple` with CI wait”
- “Build release AAB for Play internal”
- `@Agent/07-deployment/SKILL.md`
