# [App name] — Runtime journeys

> **Location:** `Document/09a-behavioral-flow-modeling/RUNTIME_JOURNEYS.md`  
> **Steps:** `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md`  
> **Schema:** [modeling-standards.md](modeling-standards.md)

Agent **09B** only updates each journey’s **Last result** field after a run.

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Last updated | [YYYY-MM-DD] |

## Changelog

| Date | Summary |
|------|---------|
| [YYYY-MM-DD] | Initial journeys |

---

## 1. Risk pattern index

| ID | Pattern | Typical modules |
|----|---------|-----------------|
| RP-01 | Navigation / back stack | Global |
| RP-02 | Form validation | [module] |

---

## 2. Journeys

### RT-001 — [Title]

| Field | Value |
|-------|-------|
| PRD | [FR-xxx] |
| REG | [REG-xx] or — |
| Priority | P0 |
| release_blocker | yes |
| usage_signal | must_prd |
| Risk | RP-01 |
| Tags | `[module]` |
| Tier | B |

**Steps:** S-001 → S-002

**Pass:** [observable success]

**Last result:** Not run

---

Do not add prose-only step lists here — add rows to **RUNTIME_STEPS.md** first, then reference **S-xxx** IDs.
