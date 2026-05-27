# Figuras y tablas (paper)

**Status:** stable | **Updated:** 2026-05-27 14:25 UTC

## Purpose

Presentar resultados en formato visual dentro de la wiki, sin enlaces externos ni dependencia de rutas rotas.

## Relevant data and paths

| Item | Fuente canonica |
|------|------------------|
| Diversity table | `scenarios/analysis/figures/paper/tables/table_diversity_metrics_en.md` |
| Ablation table | `scenarios/analysis/figures/paper/tables/table_ablation_metrics_en.md` |
| Core vs extended table | `scenarios/analysis/figures/paper/tables/table_core_vs_extended_en.md` |

Nota: actualmente no existe `scenarios/analysis/figures/paper/main/` ni `.../supplementary/`; por eso se eliminan esos enlaces para evitar 404.

## Methodological interpretation

## Visual summary (embedded)

```mermaid
xychart-beta
    title "Pairs with |r| >= 0.7 by feature space"
    x-axis ["reduced_17", "core_23", "full_46"]
    y-axis "pairs" 0 --> 16000
    bar [15410, 11325, 8356]
```

```mermaid
xychart-beta
    title "Silhouette by feature space (Ward, k=7)"
    x-axis ["reduced_17", "core_23", "full_46"]
    y-axis "silhouette" 0 --> 0.4
    bar [0.2318, 0.3451, 0.2680]
```

Interpretacion: `core_23` es el mejor compromiso entre separacion (silhouette) y redundancia controlada para el benchmark.

## Current status

## Tabla de diversidad (570 escenarios)

| space | n_scenarios | n_features | max_abs_r | mean_abs_r | pairs_r_ge_0.7 | pct_pairs_r_ge_0.7 | n_clusters | largest_cluster_size |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| full_46 | 570 | 46 | 1.0 | 0.2160 | 3815 | 2.4 | 7 | 394 |
| core_23 | 570 | 23 | 1.0 | 0.2287 | 5676 | 3.5 | 7 | 390 |

## Tabla de ablacion (paper)

| feature_set | n_features | max_abs_r | mean_abs_r | pairs_r_ge_0.7 | pct_pairs_r_ge_0.7 | silhouette |
|---|---:|---:|---:|---:|---:|---:|
| reduced_17 | 17 | 1.0 | 0.2529 | 15410 | 5.9535 | 0.2318 |
| core_23 | 23 | 1.0 | 0.2197 | 11325 | 4.3753 | 0.3451 |
| full_46 | 46 | 1.0 | 0.2086 | 8356 | 3.2282 | 0.2680 |

## Pending items

- Cuando se regeneren figuras PNG del paper, se pueden insertar aqui con imagen embebida directa en esta misma pagina.

## Internal links

[Home](Home), [Resultados-Actuales](Resultados-Actuales), [07-Diversity-Validation](07-Diversity-Validation)

## Paper usage

Results section: tablas de diversidad/ablacion y narrativa metodologica.
