# Runtime journey template (legacy pointer)

> **Canonical template:** [Agent/09a-behavioral-flow-modeling/runtime-journeys-template.md](../09a-behavioral-flow-modeling/runtime-journeys-template.md)  
> **Owner:** Agent **09A** — `Document/09a-behavioral-flow-modeling/RUNTIME_JOURNEYS.md` and `RUNTIME_STEPS.md`

Agent **09B** only updates each journey’s **Last result** field after a run.

---

## Journey block (copy for 09A)

```markdown
### RT-NN — [Title]

| Field | Value |
|-------|-------|
| PRD | [FR-xxx] |
| REG | [REG-xx] or — |
| Priority | P0 |
| Risk | RP-xx |
| Tags | `module` |
| release_blocker | yes |
| Tier | B |

**Steps:** S-xxx → S-yyy → S-zzz

**Pass:** [observable success]

**Last result:** Not run
```

Do not add prose-only step lists here — add rows to `RUNTIME_STEPS.md` first, then reference IDs.
