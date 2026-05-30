# [Product Name] — Execution Plan

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Draft |
| Last updated | [YYYY-MM-DD] |
| Source architecture | Document/02-prd-to-architecture/ARCHITECTURE.md v[X.X] |
| Source PRD(s) | [Document/01-requirements-to-prd/PRD-x.md, …] |

---

## 1. Purpose

[1–2 sentences: this plan breaks the architecture into ordered, implementable work units.]

## 2. How to use this plan

- Work **top to bottom** within each epic; respect **Dependencies**.
- Mark tasks `Done` only when **Acceptance criteria** are met.
- One implementer session ≈ 1–3 tasks of size **S** or **1 M** task.

### Size legend

| Size | Typical effort |
|------|----------------|
| **S** | ≤ 2 hours |
| **M** | 2–6 hours |
| **L** | 6–12 hours |
| **XL** | > 12 hours — should be split |

### Status values

`Todo` | `In Progress` | `Blocked` | `Done`

## 3. Epic overview

| Epic ID | Name | Tasks | Depends on | Architecture phase |
|---------|------|-------|------------|-------------------|
| E-01 | | | — | |

```mermaid
flowchart LR
  E01[E-01] --> E02[E-02]
  E02 --> E03[E-03]
```

## 4. Execution backlog

### Epic E-01: [Name]

**Goal:** [Outcome when epic is complete]

| Task ID | Title | Size | Status | Depends on | Owner |
|---------|-------|------|--------|------------|-------|
| T-001 | | S | Todo | — | |

#### T-001 — [Title]

| Field | Value |
|-------|-------|
| Layer | Data / Domain / UI / Infra |
| Components | [files, classes] |
| PRD refs | FR-xxx |
| Arch refs | §x.x |

**Description:** [What to build]

**Acceptance criteria:**

- [ ] [Testable criterion]
- [ ] [Testable criterion]

**Notes:** [Optional risks, open questions]

---

[Repeat task blocks per epic.]

## 5. Critical path

| Order | Task ID | Title |
|-------|---------|-------|
| 1 | T-001 | |

## 6. Testing checklist (V1)

| Area | Minimum verification |
|------|---------------------|
| Data / services | |
| Domain logic | |
| UI smoke | |

## 7. Out of scope (this plan)

[Explicitly deferred items from architecture post-V1 / PRD Could / Won't.]

## 8. Traceability

| Task ID | PRD | Architecture |
|---------|-----|--------------|
| T-001 | FR-201 | §5.1 TaskDao |

## 9. Progress summary

| Epic | Total | Done | % |
|------|-------|------|---|
| E-01 | | 0 | 0% |

**Overall:** 0 / N tasks complete
