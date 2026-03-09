# Diversity status

**English** | [Español](Diversity-status-es)

---

Current status of **diversity criteria** and actions taken to reduce correlation between scenarios.

---

## Criteria (reminder)

- **|r| < 0.7** for ≥95% of pairs (Pearson on feature vectors).
- **Minimum cosine distance > 0.05** (no almost-identical pairs).
- **Silhouette > 0.3** (Ward k=7).

---

## Current status (full 46 features)

| Criterion | Status |
|-----------|--------|
| Pairs with \|r\| < 0.7 | **96.2%** (target ≥95%) ✓ |
| Pairs with \|r\| ≥ 0.7 | 92 (3.8%) |
| Min cosine distance | **0.0402** (3 pairs &lt; 0.05) |
| Silhouette (k=7) | **0.333** (target > 0.3) ✓ |

**Ablation (17 vs 24 vs 46):** Core 24 gives the best Silhouette (0.41); full 46 gives the fewest high-|r| pairs (3.8%). See `analysis/reports/ablation_report.txt` and `data/ablation_metrics.csv`.

---

## Pairs that are too correlated

There are **92 pairs** with |r| ≥ 0.7 (target &lt;3%). Examples (see full list in `analysis/reports/correlation_report.txt`):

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
