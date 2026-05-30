# [Product Name] — Implementation Architecture

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Draft |
| Last updated | [YYYY-MM-DD] |
| Source PRD(s) | [Document/01-requirements-to-prd/PRD-x.md v[X.X], …] |
| Platform | Flutter |

---

## 1. Architecture overview

[2–4 sentences: chosen style, main layers, and how they support PRD goals.]

### 1.1 Architectural principles

| Principle | Rationale (from PRD) |
|-----------|----------------------|
| [Principle] | [Why] |

### 1.2 High-level diagram

```mermaid
flowchart TB
  subgraph presentation [Presentation]
    UI[Flutter UI]
  end
  subgraph domain [Domain]
    UC[Use Cases / Services]
    DM[Models]
  end
  subgraph data [Data]
    REPO[Repositories / Services]
    BACKEND[(Backend if any)]
  end
  UI --> UC
  UC --> REPO
  REPO --> BACKEND
```

## 2. Technology stack

| Layer | Choice | Version / notes |
|-------|--------|-----------------|
| Language | Dart | [from pubspec.yaml] |
| UI | Flutter / Material 3 | |
| Structure | [e.g. lib/screens, lib/services] | |
| Persistence / backend | [From PRD only] | |
| Async | [e.g. async/await, streams] | |
| Navigation | [routes / Navigator] | |

[Only include what PRD scope requires.]

## 3. Package structure

```
lib/
├── screens/
├── widgets/
├── models/
├── services/
└── ...
```

[Adjust to PRD modules and existing repo layout.]

## 4. Domain model

[Entities, fields, relationships — from PRD §5 and §7.]

| Domain type | Key fields | Notes |
|-------------|------------|-------|
| [Entity] | | |

### 4.1 Enumerations and taxonomies

| Type | Values | Notes |
|------|--------|-------|

## 5. Data layer

### 5.1 Schema / collections

[Firestore collections, local DB, APIs — per PRD.]

### 5.2 Access patterns

| Component | Responsibility |
|-----------|----------------|
| [Service/Repository] | |

### 5.3 Migrations and seed data

[If applicable.]

## 6. Domain / application layer

| Use case / operation | Input | Output | PRD refs |
|----------------------|-------|--------|----------|
| [Name] | | | FR-* |

## 7. Presentation layer

### 7.1 Screen map (PRD → UI)

| PRD screen | lib path / route | State / VM | Primary operations |
|------------|------------------|------------|------------------|
| [Screen] | | | |

Reference **`UI_SPEC-<basename>.md`** when present for tokens and layout.

### 7.2 Navigation graph

```mermaid
flowchart LR
  [ScreenA] --> [ScreenB]
```

### 7.3 UI state patterns

[Loading, error, empty states.]

## 8. Cross-cutting concerns

### 8.1 Product rules (implementation)

| Rule ID | Enforcement layer | Mechanism |
|---------|-------------------|-----------|
| R-001 | | |

## 9. Non-functional requirements

| Concern | Approach |
|---------|----------|
| [Concern] | |

## 10. V1 implementation phases

| Phase | Scope | PRD modules |
|-------|-------|-------------|
| 1 | | |

## 11. Traceability matrix

| PRD ID | Source PRD file | Architecture section | Component(s) |
|--------|-----------------|---------------------|--------------|
| FR-001 | PRD-[name].md | §6, §7 | |

## 12. Decisions, alternatives, and open questions

### Architecture decisions (ADRs)

| ID | Decision | Alternatives considered |
|----|----------|-------------------------|
| ADR-001 | | |

### Open questions

- [From PRD §12 + cross-PRD conflicts + technical unknowns]
