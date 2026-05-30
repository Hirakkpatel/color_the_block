# [Product Name] — Validation Report

| Field | Value |
|-------|-------|
| Report ID | VAL-[YYYYMMDD]-[nn] |
| Version | 1.0 |
| Status | Pass / Fail / Pass with warnings |
| Generated | [YYYY-MM-DD HH:mm] |
| PRD(s) in scope | [Document/01-requirements-to-prd/PRD-x.md, …] per ACTIVE.md |
| Architecture version | Document/02-prd-to-architecture/ARCHITECTURE.md v[X.X] |
| Execution plan version | Document/03-task-breakdown/EXECUTION_PLAN.md v[X.X] |
| Code revision | [git SHA or “unversioned”] |

---

## 1. Executive summary

| Metric | Count |
|--------|-------|
| **Critical** | 0 |
| **Major** | 0 |
| **Minor** | 0 |
| **Info** | 0 |

**Overall verdict:** [One sentence]

**Top risks:**

1. [Risk]
2. [Risk]

## 2. Validation scope

| Layer | Validated | Method |
|-------|-----------|--------|
| PRD ↔ Code | Yes | Requirement matrix + code search |
| Architecture ↔ Code | Yes | Structure & component audit |
| Execution plan ↔ Code | Yes | Task status vs filesystem |
| PRD ↔ Architecture | Yes | Traceability spot-check |
| UI_SPEC ↔ Flutter UI | [Yes/No/N/A] | Screen + nav parity with spec / SBS |
| Build & tests | [Yes/No/N/A] | `flutter analyze`, `flutter test` |

## 3. PRD ↔ Code matrix

| PRD ID | Priority | Requirement (summary) | Code evidence | Status |
|--------|----------|----------------------|---------------|--------|
| FR-101 | Must | Create idea with title | [file:symbol] | Pass / Fail / Partial / N/A |

**Status legend:** `Pass` implemented · `Partial` incomplete · `Fail` missing/wrong · `N/A` no code yet (pre-release)

## 4. Product rules (PRD §9)

| Rule ID | Rule | Enforcement found | Status |
|---------|------|-------------------|--------|
| R-001 | Finite Today | | |

## 5. Non-goals compliance

| NG ID | Non-goal | Found in code? | Status |
|-------|----------|----------------|--------|
| NG-001 | Teams/collaboration | | Pass |

## 6. Architecture ↔ Code

| Arch component | Expected location | Found | Status |
|----------------|-------------------|-------|--------|
| [Component] | [path per ARCHITECTURE] | | |

### 6.1 Layer violations

| Finding | File | Issue |
|---------|------|-------|
| | | UI calling Firestore directly without service |

### 6.2 Stack compliance

| Expected (ARCH §2) | Actual | Status |
|--------------------|--------|--------|

## 7. Execution plan ↔ Code

| Task ID | Plan status | Evidence in codebase | Match? |
|---------|-------------|----------------------|--------|
| T-001 | Done | `settings.gradle.kts` exists | Yes / No |

### 7.1 False positives

Tasks marked `Done` but not implemented.

### 7.2 Undocumented work

Code exists for tasks still `Todo`.

## 8. Findings register

| ID | Severity | Category | Description | PRD/Arch/Task ref | Remediation |
|----|----------|----------|-------------|-------------------|-------------|
| VAL-001 | Critical | PRD drift | | FR-xxx | |

## 9. Build & test results

```
Command: flutter analyze && flutter test
Result: [SUCCESS / FAILED / SKIPPED — no project]
```

| Test suite | Result | Notes |
|------------|--------|-------|
| Unit | | |
| Instrumented | | |

## 10. Recommended actions

| Priority | Action | Owner agent |
|----------|--------|-------------|
| P0 | Fix VAL-001 before release | 04-code-generation |
| P1 | Update PRD if intentional change | 01-requirements-to-prd |

## 11. Re-validation

Re-run validation when:

- [ ] After each epic (E-0x) completes
- [ ] Before marking V1 complete
- [ ] After any PRD or architecture change

**Next validation trigger:** [e.g. after E-04 complete]
