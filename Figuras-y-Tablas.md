# Figuras y tablas (paper)

**Status:** stable | **Updated:** 2026-05-27 17:41 UTC

## Purpose

Presentar resultados en formato visual dentro de la wiki, sin enlaces externos ni dependencia de rutas rotas.

## Relevant data and paths

| Item | Fuente canonica |
|------|------------------|
| Diversity table | `scenarios/analysis/figures/paper/tables/table_diversity_metrics_en.md` |
| Ablation table | `scenarios/analysis/figures/paper/tables/table_ablation_metrics_en.md` |
| Core vs extended table | `scenarios/analysis/figures/paper/tables/table_core_vs_extended_en.md` |

Figuras embebidas desde `assets/diversity/` (copiadas del pipeline paper).

## Methodological interpretation

## Figuras principales (embebidas)

![Histograma Pearson](assets/diversity/histogram_correlations_pearson_paper.png)

![Ablacion pares |r|>=0.7](assets/diversity/ablation_pairs_high_bar.png)

![Ablacion silhouette](assets/diversity/ablation_silhouette_bar.png)

![PCA por familia](assets/diversity/pca_by_family.png)

![Heatmap feature-feature core](assets/diversity/heatmap_feature_feature_core.png)

![Histograma Spearman (supplementary)](assets/diversity/histogram_correlations_spearman_paper.png)

Interpretacion: el corpus cumple el criterio operativo (>=95% pares con |r|<0.7 en full-46); los pares TP06↔TP11 con r=1 son redundancias estructurales documentadas.

## Current status

## Tabla de diversidad (540 escenarios)

| space | n_scenarios | n_features | max_abs_r | pairs_r_ge_0.7 | pct | silhouette |
|---|---:|---:|---:|---:|---:|---:|
| full_46 | 540 | 46 | 1.0 | 3378 | 2.3% | 0.2354 |
| core_23 | 540 | 23 | 1.0 | 5029 | 3.5% | 0.3045 |

## Tabla de ablacion (paper)

| feature_set | n_features | pairs_r_ge_0.7 | pct | silhouette |
|---|---:|---:|---:|---:|
| reduced_17 | 17 | 7425 | 5.1% | 0.3355 |
| core_23 | 23 | 5029 | 3.5% | 0.3045 |
| full_46 | 46 | 3378 | 2.3% | 0.2354 |

## Pending items

- Revisar figuras PCA/cluster tras cambios de clustering.

## Internal links

[Home](Home), [Resultados-Actuales](Resultados-Actuales), [07-Diversity-Validation](07-Diversity-Validation)

## Paper usage

Results section: tablas de diversidad/ablacion y narrativa metodologica.
