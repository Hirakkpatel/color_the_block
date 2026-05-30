# Testing standards (Agent 06)

Reference for **`06-automated-testing`**. Follow unless **ARCHITECTURE.md** overrides.

## Test layers

| Layer | Location | Tool | Use for |
|-------|----------|------|---------|
| **Unit** | `test/` | `flutter_test` | Domain logic, parsers, services (mock IO per architecture) |
| **Widget** | `test/` | `testWidgets` | Screens, dialogs, forms |
| **Integration** | `integration_test/` | `integration_test` + device | End-to-end journeys when in scope |

**Behavioral flow testing (device):** agents **09A** / **09B** — findings should become widget/integration tests here when reproducible.

## Commands

From repo root:

```powershell
flutter analyze
flutter test
flutter test integration_test -d DEVICE_ID   # when integration_test/ exists
```

## Naming

| Kind | Pattern |
|------|---------|
| Test file | `<subject>_test.dart` |
| Test group | Match module under test |
| Regression | **`REGRESSION.md`** (app-wide); per-PRD links in `TEST_PLAN-<basename>.md` §7 |

## Coverage priorities

| Priority | Targets |
|----------|---------|
| P0 | Must **FR-*** logic from PRD(s) in ACTIVE |
| P1 | Widget tests for primary screens in architecture |
| P2 | Gaps from `Document/05-validation/VALIDATION_REPORT.md` |

Targets come from **PRD** and **ARCHITECTURE** — not a fixed product domain list.

## Pre-release

Before agent **07**, `flutter test` should be green and **REGRESSION.md** documented.

## Out of scope for 06

- Device-only lifecycle/IME issues — **09B** (after **09A** model)
- Replacing manual QA — document limits in TEST_PLAN
