# Behavioral Flow Test Report

> Write to **`Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md`**. Agent **09B** is weekly and independent of **09A** (like agent **12**).

| Field | Value |
|-------|-------|
| Report ID | RS-YYYY-MM-DD-NNN |
| Version | 1.0 |
| App version | [from pubspec.yaml] |
| Run date | [YYYY-MM-DD] |
| Agent | 09b-behavioral-flow-testing |
| Model inputs | RUNTIME_STEPS.md v[date], RUNTIME_JOURNEYS.md v[date] (09A) |
| Execution tier | A / B / C |
| Device | [model / emulator API level] |
| Verdict | Pass / Pass with warnings / Fail |

---

## 1. Summary

| Metric | Value |
|--------|-------|
| Journeys planned | |
| Journeys executed | |
| Pass | |
| Fail | |
| Blocked / Skip | |
| Findings (P0–P3) | |

**One-line summary:** [e.g. Fail — RT-03 at S-107 convert cancel; keyboard dispose]

**Agent 06 pre-flight:** `flutter test` — [pass/fail + count]

**09A model:** [current / stale — recommend weekly **`run 09a`** if stale]

---

## 2. Execution context

| Item | Value |
|------|-------|
| Scope | Full / Delta / Crash-driven / Smoke |
| Trigger | Pre-release / after UI change / user request |
| Changed areas (if delta) | [files or EXECUTION_PLAN tasks] |
| Inputs used | RUNTIME_STEPS, RUNTIME_JOURNEYS, VALIDATION_REPORT, Feedback/… |

---

## 3. Journey results

| Journey | Title | Tier | Result | Failed step | Notes |
|---------|-------|------|--------|-------------|-------|
| RT-01 | | B | Pass | — | |
| RT-03 | | B | Fail | S-107 | RS-001 |

---

## 4. Findings

| ID | Class | Sev | Journey | Step | Summary | Route |
|----|-------|-----|---------|------|---------|-------|
| RS-001 | LIFE | P0 | RT-03 | S-107 | TextEditingController after dispose | 04, 06 |

### RS-001 — [title]

**Observed:**  
**Expected:** [from RUNTIME_STEPS.md next state / journey pass criteria]  
**Steps to reproduce:** RT-03 through S-107 (see RUNTIME_STEPS.md)  
**Log excerpt:**

```
[paste]
```

**Recommended fix agent:** 04  
**Regression test for agent 06:** [widget test description]  
**Model gap (if any):** 09A — [undocumented step or wrong state text]

---

## 5. Evidence

| Journey | Step | Artifact |
|---------|------|----------|
| RT-03 | S-107 | `Feedback/runtime-logs-….md` or inline above |

---

## 6. Risk pattern registry (execution hits)

| Risk ID | Status | Journeys / steps | Notes |
|---------|--------|------------------|-------|
| RP-01 | Hit / Clear | RT-03, S-104–S-107 | |

Model updates to risk index → agent **09A** in `RUNTIME_JOURNEYS.md` §2.

---

## 7. Follow-up actions

| Action | Owner agent | Priority |
|--------|-------------|----------|
| Fix dispose in convert dialog | 04 | P0 |
| Add `idea_convert_dialog_test.dart` | 06 | P0 |
| Add step for [undocumented path] | 9A | P2 |
| Re-run agent 09b | 09B | After 04 (+ 09A if model changed) |

---

## 8. Release recommendation

| Gate | Status |
|------|--------|
| Agent 06 `flutter test` | |
| agent 09a model (steps/journeys) | |
| Agent 09B runtime (this report) | |
| Agent 07 deploy allowed | Yes / No |

**Recommendation:** [Proceed to 07 / Fix 04+06 first / run 09a then 09b / Accept warnings …]

---

## 9. History

| Report ID | Date | Verdict |
|-----------|------|---------|
| | | |
