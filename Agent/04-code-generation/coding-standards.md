# Coding standards (Agent 04)

Reference for **`04-code-generation`**. Follow unless **`Document/02-prd-to-architecture/ARCHITECTURE.md`** or the PRD explicitly overrides.

## Project layout

```text
<repo-root>/                    # Flutter app (pubspec.yaml here)
├── lib/                        # Dart source
├── test/                       # Unit + widget tests
├── integration_test/           # Optional device tests
├── android/ , ios/             # Platform hosts
├── pubspec.yaml
├── Document/                   # Pipeline docs (not app code)
│   ├── 02-prd-to-architecture/ARCHITECTURE.md
│   ├── 03-task-breakdown/EXECUTION_PLAN.md
│   └── 01-requirements-to-prd/PRD-*.md, UI_SPEC-*.md, ACTIVE.md
└── Agent/                      # Agent kit (template repos)
```

## Flutter stack

| Topic | Standard |
|-------|----------|
| Language | Dart version in `pubspec.yaml` |
| UI | Flutter Material 3 unless architecture says otherwise |
| Backend / state | Per **ARCHITECTURE** and **PRD** (Firebase, REST, local-only, etc.) |
| Navigation | Per architecture — typically `lib/screens/` + routes |
| Build | `flutter analyze`, `flutter test`, platform builds as needed |

## Layer rules

Match folder names and dependencies from **ARCHITECTURE §3**. Typical pattern:

| Layer | Location | May depend on | Must not |
|-------|----------|---------------|----------|
| Screens / widgets | `lib/screens/`, `lib/widgets/` | domain, data abstractions | Ad-hoc IO bypassing defined services |
| Domain | `lib/domain/` or per architecture | models | Direct UI framework in pure logic |
| Data | `lib/data/`, `lib/services/` | models, SDKs | UI imports |

If the repo already uses different folder names, **extend existing layout** — do not impose a second structure.

## Naming

| Kind | Pattern |
|------|---------|
| Screens | `*_screen.dart` (or match existing) |
| Services / repos | `*_service.dart`, `*_repository.dart` |
| Models | Match architecture / existing `lib/` |
| Tests | `*_test.dart` under `test/` |

## Quality bar

- `flutter analyze` — zero errors before marking plan tasks **Done**
- `flutter test` when tests exist for the changed area
- UI copy from **PRD** / **UI_SPEC** — no lorem in shipped flows
- Security rules and API keys: never commit secrets

## What not to do

- Do not add `.env`, keystores, or credentials to the repo
- Do not refactor unrelated modules in the same task
- Do not assume a fixed `applicationId` or Firebase project id
