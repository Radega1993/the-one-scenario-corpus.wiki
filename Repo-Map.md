# Repo map (wiki)

**Status:** stable | **Updated:** 2026-05-27 18:12 UTC

## Purpose

Mapa navegable del repositorio para trabajar desde la wiki sin salir a rutas externas.

## Relevant data and paths

| Ruta | Rol |
|------|-----|
| `scenarios/base_scenarios/` | 45 bases estructurales (sin TP) |
| `scenarios/corpus_v1/` | 540 escenarios ambientales |
| `scenarios/stress_controls/` | 30 escenarios stress/control |
| `scenarios/analysis/data/` | CSV de análisis y manifiestos |
| `scenarios/analysis/reports/` | reportes canónicos y validaciones |
| `scenarios/analysis/figures/` | tablas/figuras generadas |
| `scenarios/setup/` | scripts de generación y migración |

## Methodological interpretation

Esta página resume la topología operativa del benchmark:

1. Capa estructural: `base_scenarios`
2. Capa benchmark: `corpus_v1` + `stress_controls`
3. Capa analítica: `analysis/data`, `analysis/reports`, `analysis/figures`

Objetivo: trazabilidad rápida de artefactos para redacción de paper.

## Current status

- [x] Mapa funcional para scope 45/540/30/570
- [x] Sin dependencia de enlaces externos a GitHub
- [x] Navegable desde Home

## Pending items

- Mantener sincronizado con `02-Corpus-Overview` ante futuros cambios de estructura.

## Internal links

[Home](Home), [02-Corpus-Overview](02-Corpus-Overview), [Pipeline](Pipeline)

## Paper usage

Appendix de organización y trazabilidad del repositorio.
