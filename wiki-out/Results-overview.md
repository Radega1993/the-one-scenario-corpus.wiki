# Results overview

**English** | [Español](Results-overview-es)

---

Summary of the main results and links to more detailed pages. All numbers refer to **corpus_v1** with **60 scenarios** and **24 core features** (diversity reference); extended space has 46 features. Justification of core vs discarded: [features_core_vs_extended.md](../../analysis/docs/features_core_vs_extended.md), [features_decision.md](../../analysis/docs/features_decision.md). Single reference: [RESULTADOS_ACTUALES.md](../../analysis/reports/RESULTADOS_ACTUALES.md).

---

## Feature space

| Item | Value |
|------|--------|
| Scenarios (n) | 60 |
| Core features (diversity) | 24 |
| Extended features (exploration) | 46 |
| Normalisation | Z-score per feature (NaN → 0 after z-score) |

---

## Correlation results — Core 24 (Pearson)

*Reference space for diversity and paper.*

| Metric | Value |
|--------|--------|
| **max \|r\|** | **0.9708** (U11↔U12) |
| **Total pairs** | 1770 |
| **Pairs with \|r\| ≥ 0.7** | **88 (5.0%)** |
| **Pairs with \|r\| < 0.7** | **95.0%** |
| **Target** | ≥95% with \|r\| < 0.7 |

Full 46-feature space: 54 pairs (3.1%) with \|r\| ≥ 0.7; max \|r\| 0.9357. See `analysis/reports/correlation_core24_report.txt` and `correlation_report.txt`.

---

## Spearman (rank correlation)

*(Core 24; see reports for full 46.)*

| Metric | Value |
|--------|--------|
| max \|r\| | (see correlation_report.txt) |
| Pairs with \|r\| ≥ 0.7 | (see reports) |

---

## Distance and similarity (core 24)

| Metric | Value |
|--------|--------|
| **Cosine distance** | min = **0.0295**, mean (see reports) |
| **Euclidean distance** | (see reports) |
| **Silhouette (Ward k=7)** | **0.3227** |

---

## Clustering (Ward, k=7)

| Metric | Value |
|--------|--------|
| Silhouette (core 24) | 0.3227 |
| Use | Cluster assignments in `cluster_assignments.csv` |

---

## Top correlated pairs (core 24)

*(From correlation_core24_report.txt.)*

Highest: U11 ↔ U12 (r ≈ 0.97). Full list: `analysis/reports/correlation_core24_report.txt`. Diversification status: [Diversity status](Diversity-status) and `scenarios_to_diversify_core24.txt`.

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
