# Resultados actuales del corpus

**Status:** stable | **Updated:** 2026-05-27 18:12 UTC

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

## Freeze activo (diversidad)

- Scope: **540** escenarios en `corpus_v1/` (sin `stress_controls`).
- Umbral de diversidad: **|r| >= 0.7**.
- Pares totales: C(540,2) = **145 530**.

## Metricas principales (17 / 23 / 46)

| Espacio | max |r| | Pares |r| >= 0.7 | Silhouette (Ward k=7) |
|---------|----------|-------------------|------------------------|
| **Reduced-17** | 1.0 | 7,425 (5.1%) | 0.3355 |
| **Core-23** | 1.0 | 5,029 (3.5%) | 0.3045 |
| **Full-46** | 1.0 | 3,378 (2.3%) | 0.2354 |

**Feature-feature (core):** `mm_WDM ↔ mm_Bus = 0.9354`

Interpretacion: **core-23** es el compromiso metodologico recomendado (interpretable y silhouette > full-46). Los 30 escenarios de stress se documentan aparte.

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
