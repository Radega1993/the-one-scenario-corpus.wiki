# Results overview

**English** | [Español](Results-overview-es)

---

Summary of current analysis results for **corpus_v1** and latest scenario-fix status.  
Reference source: [`analysis/reports/RESULTADOS_ACTUALES.md`](../../analysis/reports/RESULTADOS_ACTUALES.md).

---

## Feature space

| Item | Value |
|------|--------|
| Scenarios (n) | 60 |
| Core features (diversity reference) | 24 |
| Extended features (exploration) | 46 |
| Normalisation | Z-score per feature (NaN -> 0 after z-score) |

---

## Correlation results

### Core 24 (diversity reference)

| Metric | Value |
|--------|--------|
| max \|r\| | 0.9712 |
| Mean \|r\| | 0.2166 |
| Total pairs | 1770 |
| Pairs with \|r\| >= 0.7 | 93 (5.3%) |
| Pairs with \|r\| < 0.7 | 94.7% |
| Cosine distance (min) | 0.0289 |
| Silhouette (Ward k=7) | 0.3174 |

Source: `analysis/reports/correlation_core24_report.txt`.

### Full 46 features

| Metric | Value |
|--------|--------|
| max \|r\| | 0.9364 |
| Mean \|r\| | 0.1993 |
| Total pairs | 1770 |
| Pairs with \|r\| >= 0.7 | 57 (3.2%) |
| Pairs with \|r\| < 0.7 | 96.8% |
| Cosine distance (min) | 0.0585 |
| Silhouette (Ward k=7) | 0.2924 |
| Criterion (>=95% with \|r\| < 0.7) | Met |

Source: `analysis/reports/correlation_report.txt`.

---

## Ablation (17 vs 24 vs 46)

| Set | max \|r\| | mean \|r\| | pairs >= 0.7 | silhouette |
|-----|-----------|------------|---------------|------------|
| reduced_17 | 0.9800 | 0.2384 | 97 (5.5%) | 0.2727 |
| core_24 | 0.9712 | 0.2166 | 93 (5.3%) | 0.3174 |
| full_46 | 0.9364 | 0.1993 | 57 (3.2%) | 0.2924 |

Source: `analysis/reports/ablation_report.txt`.

---

## Scenario-fix status (map bounds)

Recent simulation errors caused by `Map node ... out of world bounds` were fixed by adjusting `MovementModel.worldSize` in map-based scenarios:

- `V1_TaxiLow_HelsinkiMedium` -> `8400, 7504`
- `V2_TaxiHigh_HelsinkiMedium` -> `8400, 7504`
- `V3_BusOnlyCarriers_HelsinkiMedium` -> `8400, 7504`
- `V4_CarOwnership_0_HelsinkiMedium` -> `8400, 7504`
- `R4_ParkRangers_HelsinkiMedium` -> `8400, 7504`
- `D5_UAVMule_FastRoute_HelsinkiMedium` -> `8400, 7504`

The last full user validation reported **56/60 OK, 4 failing** before the final updates of `V1`, `V2`, `V4`, and `R4`. Re-run full simulation to confirm final **60/60 OK**.

---

## See also

- [Methodology](Methodology)
- [Figures](Figures)
- [Corpus overview](Corpus-overview)
