# Diversity and Correlation Demonstration

This page documents how the active benchmark corpus [`corpus_v1`](../corpus_v1/) was validated for **geometric diversity** in feature space. The goal is to show that the scenario set is suitable for DTN/OppNet protocol benchmarking—not that every scenario is statistically independent, but that the corpus avoids obvious duplicates and covers distinct mobility, density, map, and traffic regimes.

**Scope:** **540** scenarios (6 environmental families × 12 Traffic Profiles). **`stress_controls`** (30 scenarios on `ControlCompactGrid`) is **excluded** from this analysis and documented separately in [Stress / control family](15-Stress-Controls-Family).

---

## Purpose

The synthetic benchmark must support fair protocol comparison across many operating conditions. Diversity validation answers:

- Are scenarios **too similar** in configuration space (redundant benchmarks)?
- Does the corpus **span** different structural regimes (urban, campus, vehicles, rural, disaster, social) and traffic overlays?

**Design intent:**

- We do **not** require all scenarios to be fully independent; some correlation is expected (same base map, related TPs).
- We **do** avoid obvious duplicates and document high-similarity pairs.
- **Clustering** and **silhouette** are **validation tools**, not optimization targets—we are not forcing artificial clusters.

---

## From narrative scenarios to measurable vectors

Each `.settings` file is parsed into a **numeric feature vector** summarizing map scale, mobility mix, radio/buffer parameters, traffic generators, and patterns. Comparisons use **Z-normalized** vectors (per-feature mean 0, variance 1), not scenario names or family labels.

**Z-space** means that every feature is normalized by subtracting its mean and dividing by its standard deviation. This prevents features with large numeric scales (e.g. `world_area`, `bufferSize`) from dominating the comparison. NaN values are handled per project policy: z-score is computed ignoring NaN, then NaN positions are imputed to 0 in standardized space (see [features_core_vs_extended.md](../analysis/docs/features_core_vs_extended.md)).

Metrics are computed on **vectors**, not on narrative labels.

---

## Feature spaces

Three feature spaces are used for ablation and reporting:

| Feature space | Number of features | Role |
|---------------|-------------------:|------|
| **Reduced** | 17 | Compact representation for ablation |
| **Core** | 23 | **Main interpretable space** for the paper |
| **Extended** | 46 | Full feature set for robustness checks |

- **Reduced-17:** smallest set; useful to see how much diversity information is lost when compressing features.
- **Core-23:** primary space for diversity narrative, feature–feature redundancy checks, and `correlation_core23` reports.
- **Extended-46:** full extraction from settings; lowest pairwise redundancy in Pearson terms but less interpretable per feature.

---

## Correlation between scenarios

Pairwise similarity between scenarios *i* and *k* is computed as correlation between their Z-vectors (dimension *d* = 17, 23, or 46).

### Pearson correlation

Pearson *r* measures **linear** similarity between two scenario vectors.

- **Threshold:** \|r\| ≥ **0.7** is treated as **high similarity** (potential redundancy).
- High *r* is not always an “error”—it flags scenarios that may behave similarly in feature space.
- Low *r* indicates different configuration profiles along the chosen features.

### Spearman correlation

Spearman *r* compares **rank order** of feature values across scenarios. It is robust to monotonic non-linear relationships and serves as a **robustness check** against Pearson.

On the current corpus (Extended-46): mean \|r\| is higher for Spearman (0.29) than Pearson (0.22), and more pairs exceed 0.7 under Spearman (7 452 vs 3 346). Rank-order similarity can flag redundancy even when linear correlation is moderate.

### How to interpret low Pearson and low Spearman

If **both** Pearson and Spearman are **low** for a pair, the two scenarios:

- are not similar linearly;
- do not share a similar rank ordering across features;
- likely represent **structurally different** configurations in the chosen feature space;
- are **not duplicates** in that space.

**Caution:** “low” does not automatically mean “better for benchmarking.” Scenarios can be distant in feature space yet still yield poor contact opportunities or uninformative routing outcomes. Geometric diversity must be complemented by **simulation metrics** (delivery ratio, latency, overhead).

**Asymmetric cases:**

- **High Pearson, low Spearman:** strong linear alignment but different relative ordering of features—uncommon but worth inspecting.
- **Low Pearson, high Spearman:** monotonic but non-linear relationship—Spearman flags similarity Pearson understates.

---

## Distance-based diversity

### Cosine distance

Cosine distance (here: 1 − cosine similarity) measures difference in **direction** of Z-vectors.

- Small distance → similar relative profiles.
- Large distance → more distinct profiles.

**Current corpus (Extended-46):** minimum cosine distance ≈ 0; mean ≈ **0.997**; **477** pairs with cosine distance &lt; 0.05 (near-collinear).

### Euclidean distance

Euclidean distance measures **absolute** separation in normalized space. It complements cosine by reflecting overall magnitude of differences across all features.

**Current corpus (Extended-46):** minimum **0**; mean ≈ **7.24** (on 46-dimensional Z vectors).

---

## Clustering structure

### Ward hierarchical clustering

Scenarios are grouped with **Ward’s method** on Z-vectors (default **k = 7** clusters). This checks whether the corpus has **global structure** in feature space.

- Clusters **do not replace** designed environmental families.
- Families are narrative design units; clusters are empirical groupings and need not align 1:1.

**Cluster sizes (Extended-46, Ward k=7):** 101, 24, 55, 56, 52, 12, 240 scenarios.

### Silhouette score

Silhouette measures **cohesion vs separation** of assigned clusters (−1 to 1).

- Higher → clearer cluster boundaries.
- Near 0 → overlapping groups.

| Space | Silhouette (Ward k=7) |
|-------|----------------------:|
| Reduced-17 | 0.3355 |
| Core-23 | 0.3045 |
| Extended-46 | 0.2375 |

We do **not** require a perfect silhouette: the benchmark aims for realistic variety, not artificially separated clusters. Extended-46 is below the informal 0.3 target; Core-23 and Reduced-17 are at or above it.

---

## Feature-feature redundancy

Scenario diversity is not enough: **features** must not duplicate the same information. On the **Core-23** matrix (23×23 correlations across scenarios):

| Metric | Value |
|--------|------:|
| Pairs with \|r\| ≥ 0.7 | (few; dominated by mobility flags) |
| Pairs with \|r\| ≥ 0.9 | **1** |
| Most correlated pair | **`mm_WDM` ↔ `mm_Bus`** (r = **0.9354**) |

This residual dependency is documented; the core set still balances interpretability and coverage. High feature–feature correlation would justify dropping or merging features in a future revision.

---

## Ablation study: Reduced-17 vs Core-23 vs Extended-46

| Space | Features | Pairs \|r\| ≥ 0.7 | Percentage | Silhouette | Interpretation |
|-------|----------|------------------:|-----------:|-----------:|----------------|
| **Reduced-17** | 17 | 7 425 | 5.1% | 0.3355 | More high-correlation pairs; compact but loses discriminative dimensions |
| **Core-23** | 23 | 5 029 | 3.5% | 0.3045 | **Recommended paper space** — interpretable, moderate redundancy |
| **Extended-46** | 46 | 3 346 | 2.3% | 0.2375 | Lowest Pearson redundancy; weaker silhouette; use for robustness |

**Reading the ablation:**

- **Reduced** drops dimensions → can **inflate** apparent similarity (more pairs ≥ 0.7).
- **Extended** adds detail → **fewer** high-Pearson pairs but fuzzier cluster structure.
- **Core-23** is the best compromise for **interpretability**, reporting, and alignment with feature–feature analysis.

**Recommendation:** use **Core-23** as the primary feature space in the paper; cite Extended-46 and Reduced-17 as sensitivity checks.

---

## Main figures

Paths are relative to this wiki directory (`scenarios/.wiki-clone/`).

### Correlation distributions

![Pearson correlation histogram](../analysis/figures/histogram_correlations_pearson.png)

![Spearman correlation histogram](../analysis/figures/histogram_correlations_spearman.png)

Paper-styled Pearson histogram:

![Pearson histogram (paper)](../analysis/figures/paper/main/histogram_correlations_pearson_paper.png)

### Heatmaps

Block-ordered Pearson overview (curated for n=540):

![Pearson block heatmap](../analysis/figures/aggregated/pearson_block_heatmap_ordered.png)

Core-23 space:

![Pearson heatmap Core-23](../analysis/figures/by_space/heatmap_pearson_core_23.png)

Feature–feature (Core-23):

![Feature-feature heatmap](../analysis/figures/heatmap_feature_feature_core.png)

### Ablation and PCA

![Ablation high-correlation pairs](../analysis/figures/paper/main/ablation_pairs_high_bar.png)

![Ablation silhouette](../analysis/figures/paper/main/ablation_silhouette_bar.png)

![Ablation histogram comparison](../analysis/figures/aggregated/correlation_ablation_histogram_compare.png)

![PCA by environmental family](../analysis/figures/paper/main/pca_by_family.png)

![PCA by Ward cluster](../analysis/figures/paper/main/pca_by_cluster.png)

---

## Summary of current results

| Item | Value |
|------|------:|
| **Scenarios analyzed** | **540** (`corpus_v1`, no stress_controls) |
| **Environmental families** | **6** (`01_urban` … `06_social`) |
| **Traffic Profiles per base** | 12 (TP01–TP12) |
| **stress_controls** | Excluded here (30 scenarios; separate tier) |
| **Total pairs** | 145 530 |
| **Pearson pairs \|r\| ≥ 0.7 (Extended-46)** | 3 346 (2.3%); 97.7% below 0.7 |
| **Spearman pairs \|r\| ≥ 0.7 (Extended-46)** | 7 452 |
| **max \|r\|** | 1.0 (TP06 vs TP11 on many bases) |
| **Silhouette (Extended / Core / Reduced)** | 0.237 / 0.305 / 0.336 |
| **Feature–feature** | 1 pair ≥ 0.9 (`mm_WDM`–`mm_Bus`) |

**Main findings:**

- The corpus meets the **≥95% of pairs below \|r\| &lt; 0.7** criterion under Pearson (Extended-46).
- **Core-23** is the recommended reporting space.
- **Traffic Profiles** add traffic-layer variability on shared environmental bases; some TP pairs are nearly identical in feature space (documented).
- **Spearman** highlights additional rank-order similarity not captured by Pearson alone.

**Principal limitation:** geometric diversity does not guarantee useful contact or routing differentiation; validate with simulation outputs.

---

## Interpretation for the benchmark

The `corpus_v1` set is **sufficiently diverse** for protocol benchmarking when judged by:

- moderate pairwise redundancy (most pairs \|r\| &lt; 0.7 under Pearson);
- distinct families and maps in the design;
- explicit documentation of high-similarity pairs (e.g. TP06/TP11);
- complementary traffic overlays on shared bases.

Use **Core-23** for the main diversity narrative; **Extended-46** for robustness; **Reduced-17** to show that compression changes redundancy statistics.

**stress_controls** scenarios are analyzed separately—they are controls for protocol stress, not part of the main environmental diversity claim.

---

## Limitations

1. **Synthetic corpus** — features encode settings files, not real-world traces.
2. **Feature selection** — diversity is conditional on the chosen 46 (and derived 23/17) dimensions.
3. **Low correlation ≠ good routing** — contact and load matter for DTN results.
4. **Clustering ≠ validation alone** — Ward clusters are exploratory.
5. **Extreme scenarios** — some bases target edge cases (tiny range, zero cars) with low connectivity.
6. **Perfect correlations** — max \|r\| = 1.0 indicates identical Z-vectors for some pairs; investigate before claiming full orthogonality.
7. **Simulation required** — combine this page with output-metric analysis (`output_metrics` phase) for protocol studies.

---

## Files and reproducibility

### Data

- [`analysis/data/features.csv`](../analysis/data/features.csv)
- [`analysis/data/features_core.csv`](../analysis/data/features_core.csv)
- [`analysis/data/features_reduced.csv`](../analysis/data/features_reduced.csv)
- [`analysis/data/features_normalized.csv`](../analysis/data/features_normalized.csv)
- [`analysis/data/correlation_pearson.csv`](../analysis/data/correlation_pearson.csv)
- [`analysis/data/correlation_spearman.csv`](../analysis/data/correlation_spearman.csv)
- [`analysis/data/distance_cosine.csv`](../analysis/data/distance_cosine.csv)
- [`analysis/data/distance_euclidean.csv`](../analysis/data/distance_euclidean.csv)
- [`analysis/data/feature_feature_correlation_core.csv`](../analysis/data/feature_feature_correlation_core.csv)
- [`analysis/data/ablation_metrics.csv`](../analysis/data/ablation_metrics.csv)
- [`analysis/data/diversity_correlation_wiki_summary.csv`](../analysis/data/diversity_correlation_wiki_summary.csv)

### Reports

- [`analysis/reports/RESULTADOS_ACTUALES.md`](../analysis/reports/RESULTADOS_ACTUALES.md) — canonical numeric summary
- [`analysis/reports/pipeline/correlation_report.txt`](../analysis/reports/pipeline/correlation_report.txt)
- [`analysis/reports/pipeline/correlation_core23_report.txt`](../analysis/reports/pipeline/correlation_core23_report.txt)
- [`analysis/reports/pipeline/ablation_report.txt`](../analysis/reports/pipeline/ablation_report.txt)
- [`analysis/reports/pipeline/feature_feature_correlation_report.txt`](../analysis/reports/pipeline/feature_feature_correlation_report.txt)
- [`analysis/reports/pipeline/clustering_report.txt`](../analysis/reports/pipeline/clustering_report.txt)
- [`analysis/reports/wiki_diversity_correlation_review.md`](../analysis/reports/wiki_diversity_correlation_review.md)

### Commands

Use the project virtualenv (`venv/bin/python`) if system Python lacks dependencies:

```bash
cd /path/to/the-one
PY=venv/bin/python   # or: python3 with pandas/scipy/matplotlib installed

$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase features
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase features_report
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase normalize
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase correlation
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase feature_correlation
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase ablation
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase figures
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase figures_paper
$PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase tables_paper
```

Default: **`--no-stress`** (540 environmental scenarios only). For combined benchmark including controls: `--include-stress` (570 scenarios).

---

## Paper-ready statement

> The scenario corpus was validated by transforming each of the 540 environmental scenarios into a Z-normalized feature vector and analysing pairwise similarity using Pearson and Spearman correlation, cosine and Euclidean distances, Ward hierarchical clustering (k = 7), silhouette score, feature–feature redundancy on the 23-feature core, and ablation across reduced (17), core (23), and extended (46) spaces. At most 2.3% of scenario pairs exceed \|r\| = 0.7 under Pearson in the extended space (97.7% below threshold), with Core-23 at 3.5% and higher silhouette (0.30). The results support using the core feature space as the primary interpretable representation for benchmarking, while the extended space provides complementary robustness checks. Known near-duplicate pairs (e.g. TP06 vs TP11) and the residual feature dependency mm_WDM–mm_Bus are documented. Geometric diversity is complemented by simulation-based protocol metrics.

---

## See also

- [Scenario Families](05-Scenario-Families) — family design and maps
- [Traffic Profiles](06-Traffic-Profiles) — TP01–TP12
- [Usage](04-Usage) — running the analysis pipeline
- [Stress / control family](15-Stress-Controls-Family) — separate tier
