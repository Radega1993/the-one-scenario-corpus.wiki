# Results overview

**English** | [Español](Results-overview-es)

---

Summary of the main results and links to more detailed pages. All numbers refer to **corpus_v1** with **70 scenarios** and **46 features**.

---

## Feature space

| Item | Value |
|------|--------|
| Scenarios (n) | 70 |
| Features (d) | 46 |
| Normalisation | Z-score per feature |

---

## Correlation results (Pearson)

| Metric | Value |
|--------|--------|
| **max \|r\|** | **0.938** |
| **mean \|r\|** | 0.2666 |
| **Total pairs** | 2415 |
| **Pairs with \|r\| ≥ 0.7** | **98 (4.1%)** |
| **Pairs with \|r\| < 0.7** | **95.9%** ✓ |
| **Target** | ≥95% with \|r\| < 0.7 |
| **Criterion met?** | Yes ✓ |

---

## Spearman (rank correlation)

| Metric | Value |
|--------|--------|
| max \|r\| | 0.9991 |
| mean \|r\| | 0.3720 |
| Pairs with \|r\| ≥ 0.7 | 266 |

---

## Distance and similarity

| Metric | Value |
|--------|--------|
| **Cosine distance** | min = **0.0527**, mean = 1.006 |
| **Euclidean distance** | min = 0.5765, mean = 7.32 |
| **Pairs with cos_dist < 0.05** | 0 (target: 0) ✓ |
| **Min cosine target** | > 0.05 ✓ |
| **Silhouette (k=7)** | 0.294 (target > 0.3) |

---

## Clustering (Ward, k=7)

| Metric | Value |
|--------|--------|
| Silhouette | 0.0000 |
| Target | > 0.3 |
| Use | Cluster assignments in `cluster_assignments.csv` |

---

## Multiple comparisons

- **FDR (Benjamini–Hochberg, α=0.05):** 688 rejections; 98 pairs with \|r\| ≥ 0.7 and significant.
- **Bonferroni (α/2415):** 224 rejections; 98 pairs with \|r\| ≥ 0.7 and significant.
- **Goal:** No pair with high \|r\| and significant after correction — **not met** (98 such pairs).

---

## Top correlated pairs (examples)

*(From correlation_report.txt; max 5 shown.)*

1. T1_ManySmallMsgs ↔ T9_BufferStress — r ≈ 0.94  
2. R5_MountainRescue ↔ D6_ShortTtlCritical — r ≈ 0.94  
3. S3_PeriodicMeetings ↔ T5_VeryLongTtl — r ≈ 0.94  
4. U6_DenseDowntown ↔ U7_MicroMobility — r ≈ 0.93  
5. T10_HighRateLowSpeed ↔ T15_TransmitSpeed_256k — r ≈ 0.93  

Full list and diversification status: see `analysis/reports/correlation_report.txt` and [Diversity status](Diversity-status).

---

## Key figures

All 7 figures (Pearson/Spearman heatmaps, Pearson/Spearman histograms, PCA scatter, max-|r| pair scatter, outputs heatmap) are listed and shown with captions on **[Figures](Figures)**. In the repo: `scenarios/analysis/figures/`.

| Figure | File |
|--------|------|
| Heatmap Pearson (features) | heatmap_pearson.png |
| Heatmap Spearman (features) | heatmap_spearman.png |
| Histogram Pearson | histogram_correlations_pearson.png |
| Histogram Spearman | histogram_correlations_spearman.png |
| PCA scatter | scatter_pca_regression.png |
| Scatter max-|r| pair | scatter_max_r_pair_regression.png |
| Heatmap Pearson (outputs) | heatmap_pearson_outputs.png |  

---

## Subpages (to be expanded)

- [Feature-space results](Feature-space-results) — Coverage, feature table  
- [Correlation results](Correlation-results) — Pearson, Spearman, interpretation  
- [Distance and similarity results](Distance-results) — Cosine, Euclidean  
- [Clustering results](Clustering-results) — Ward, clusters by family  
- [Output metrics results](Output-metrics-results) — Delivery, latency, overhead  
- [Diversity status](Diversity-status) — Pairs to diversify, actions taken  

---

## See also

- [Methodology](Methodology) — How these results are produced  
- [Quickstart](Quickstart) — How to regenerate them  
- [Corpus overview](Corpus-overview) — Scenario families  
