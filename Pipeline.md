# Pipeline (wiki)

**Status:** stable | **Updated:** 2026-05-27 18:12 UTC

## Purpose

Flujo de ejecución y validación del benchmark explicado en formato wiki.

## Relevant data and paths

## Etapas

1. **Simulación** (`run_all_scenarios.py`)
2. **Extracción/medición** (`run_analysis.py` fases)
3. **Validación** (`scripts/validation/*`)
4. **Síntesis paper** (`Resultados-Actuales`, `Figuras-y-Tablas`, checklist)

## Artefactos clave

| Etapa | Salidas |
|------|---------|
| Simulación | reportes crudos The ONE (`reports/`) |
| Métricas | `analysis/data/output_metrics.csv`, `indirect_features_diego.csv` |
| Diversidad | reportes de correlación + ablación |
| Espacial | `spatial_occupancy_metrics.csv` |
| Wiki | páginas 01–15 + páginas temáticas

## Methodological interpretation

El pipeline separa claramente generación de datos, control de calidad y comunicación de resultados. Esta separación evita mezclar artefactos históricos con el estado activo del benchmark.

## Current status

- [x] Flujo documentado y enlazado desde Home
- [x] Integrado con páginas internas de resultados y figuras
- [x] Preparado para reproducibilidad de paper

## Pending items

- Agregar comandos canónicos finales por fase cuando cierres completamente el set de ejecución para paper.

## Internal links

[Home](Home), [14-Dashboard-and-Reproducibility](14-Dashboard-and-Reproducibility), [15-Paper-Freeze-Checklist](15-Paper-Freeze-Checklist)

## Paper usage

Methods/Reproducibility workflow del paper.
