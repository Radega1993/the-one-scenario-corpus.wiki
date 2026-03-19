# Diversity status

**English** | [Español](Diversity-status-es)

---

Current status of **diversity criteria** and actions taken. Diversity is evaluated in the **core 24** feature space (see [Features reference](../03-reference/Features-reference) for why 24 core and why others are discarded).

---

## Criteria (reminder)

- **|r| < 0.7** for ≥95% of pairs (Pearson on **core 24** feature vectors).
- **Minimum cosine distance** (no almost-identical pairs).
- **Silhouette > 0.3** (Ward k=7).

---

## Current status — Core 24 (60 scenarios)

| Criterion | Value |
|-----------|--------|
| Pairs with \|r\| ≥ 0.7 | **88 (5.0%)** |
| Pairs with \|r\| < 0.7 | **95.0%** |
| max \|r\| | **0.9708** (U11↔U12) |
| Min cosine distance | **0.0295** |
| Silhouette (k=7) | **0.3227** |

Space 46: 54 pairs (3.1%) with \|r\| ≥ 0.7; max \|r\| 0.9357. Ablation: `analysis/reports/ablation_report.txt`.

---

## Pairs that are too correlated (core 24)

Full list: **`analysis/reports/correlation_core24_report.txt`**. Highest: U11 ↔ U12 (r ≈ 0.97). Scenarios to prioritise for diversification: **`analysis/reports/scenarios_to_diversify_core24.txt`**.

---

## Scenarios to diversify / decisions made

- **List:** `analysis/reports/scenarios_to_diversify_core24.txt` (priority by core-24 high-|r| pairs).
- **Diversification** = modifying `.settings` (speed, waitTime, transmitRange, workDayLength, TTL, buffer, nrOfOffices, nrOfMeetingSpots, etc.) to move the scenario away in **core 24** space.
- **10 scenarios** were moved to `corpus_dropped_v1/` (C6, V4, U2, V5, C5, U3, U4, U6, U10, V8) due to high correlation and narrative redundancy; corpus_v1 has **60** scenarios.

---

## See also

- [Results overview](Results-overview) — Full correlation and distance numbers  
- [Methodology](Methodology) — Diversity criteria  
- [Corpus overview](Corpus-overview) — Families and design  
