# Diversity status

**English** | [Español](Diversity-status-es)

---

Current status of **diversity criteria** and actions taken to reduce correlation between scenarios.

---

## Criteria (reminder)

- **|r| < 0.7** for ≥95% of pairs (Pearson on feature vectors).
- **Minimum cosine distance > 0.05** (no almost-identical pairs).
- **No pair with cos_dist < 0.05** ✓ (currently 0).
- **Silhouette > 0.3** (current 0.294, close).

---

## Current status

| Criterion | Status |
|-----------|--------|
| Pairs with \|r\| < 0.7 | **95.9%** (target ≥95%) ✓ |
| Pairs with cos_dist < 0.05 | 0 ✓ |
| Min cosine distance | **0.0527** > 0.05 ✓ |
| Silhouette (k=7) | 0.294 (target > 0.3) |

---

## Pairs that are too correlated

There are **98 pairs** with |r| ≥ 0.7 (target &lt;3%). Examples (see full list in `analysis/reports/correlation_report.txt`):

- T1_ManySmallMsgs ↔ T9_BufferStress (r ≈ 0.94)
- R5_MountainRescue ↔ D6_ShortTtlCritical (r ≈ 0.94)
- S3_PeriodicMeetings ↔ T5_VeryLongTtl_6to24h (r ≈ 0.94)
- … and 95 more.

---

## Scenarios to diversify / decisions made

- The list of scenarios that appear in high-|r| pairs or in dense clusters is in **`analysis/reports/scenarios_to_diversify.txt`**.
- **Diversification** = modifying `.settings` (speed, waitTime, transmitRange, workDayLength, TTL, buffer, nrOfOffices, nrOfMeetingSpots, etc.) to move the scenario away in feature space.
- **Radical scenarios** (R9–R12, T11–T15, D9, etc.) were added to increase diversity; clustering and pairwise diversification have been applied in previous steps (see [ROADMAP](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/ROADMAP.md)).

*(Update this section as new diversification steps are completed.)*

---

## See also

- [Results overview](Results-overview) — Full correlation and distance numbers  
- [Methodology](Methodology) — Diversity criteria  
- [Corpus overview](Corpus-overview) — Families and design  
