# Resultados actuales del corpus

**Status:** stable | **Updated:** 2026-05-27 14:25 UTC

## Purpose

Referencia wiki de resultados congelados para paper, sin depender de enlaces a `.txt`.

## Relevant data and paths

| Recurso | Ubicacion |
|---------|-----------|
| Resumen canonico | `scenarios/analysis/reports/RESULTADOS_ACTUALES.md` |
| Correlacion core-23 | `scenarios/analysis/reports/pipeline/correlation_core23_report.txt` |
| Correlacion full-46 | `scenarios/analysis/reports/pipeline/correlation_report.txt` |
| Ablacion 17/23/46 | `scenarios/analysis/reports/pipeline/ablation_report.txt` |
| Correlacion feature-feature | `scenarios/analysis/reports/pipeline/feature_feature_correlation_report.txt` |
| Figuras paper | `scenarios/analysis/figures/paper/main/`, `.../supplementary/` |
| Tablas paper | `scenarios/analysis/figures/paper/tables/` |

**Nota:** esta pagina es el punto de entrada de lectura para resultados; los `.txt` quedan como anexos tecnicos.

## Methodological interpretation

## Freeze activo (paper benchmark)

- Scope: **570** escenarios (540 `corpus_v1` + 30 `stress_controls`).
- Umbral de diversidad: **|r| >= 0.7**.

## Metricas principales

| Espacio | max |r| | Pares |r| >= 0.7 | Silhouette (Ward k=7) |
|---------|----------|-------------------|------------------------|
| Core-23 | 1.0 | 11,325 (4.4%) | 0.3451 |
| Full-46 | 1.0 | 8,356 (3.2%) | 0.2680 |

## Ablacion (17 vs 23 vs 46)

- reduced_17: pares>=0.7 = 15,410 ; silhouette = 0.2318
- core_23: pares>=0.7 = 11,325 ; silhouette = 0.3451
- full_46: pares>=0.7 = 8,356 ; silhouette = 0.2680

Interpretacion: el set **core-23** mantiene mejor separacion de escenarios (silhouette superior) con redundancia controlada para el benchmark.

## Current status

- [x] Metricas de diversidad congeladas para el benchmark activo.
- [x] Punto de entrada wiki habilitado (sin redireccion a `.txt`).
- [x] Enlaces a reportes tecnicos mantenidos como soporte.

## Pending items

- Revalidar esta pagina si cambian settings/manifests o se vuelve a correr el pipeline de diversidad.

## Internal links

[Home](Home), [07-Diversity-Validation](07-Diversity-Validation), [08-Output-Metrics](08-Output-Metrics)

## Paper usage

Results (diversity) y Methods (validacion de representatividad).
