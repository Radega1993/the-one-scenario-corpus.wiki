# Dashboard and reproducibility

**Status:** stable | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Interactive exploration and full reproduction pipeline.

## Relevant data and paths

| Resource | Path |
|----------|------|
| Dashboard | `scenarios/analysis/dashboard.py` (Streamlit) |
| Pipeline index | [SCRIPTS_INDEX.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/SCRIPTS_INDEX.md) |
| Analysis README | [README.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/README.md) |
| Repo map | [INVENTARIO.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/INVENTARIO.md) |

**Dashboard pages:** Inicio · Perfiles TP · Explorador · Detalle escenario · Espacial · Auditoría · Pipeline clásico · Reportes crudos

## Methodological interpretation

## Official pipeline (12 steps)

See [SCRIPTS_INDEX.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/SCRIPTS_INDEX.md) for full commands.

1. Simulation — `run_all_scenarios.py --corpus corpus_v1` + Diego17 + spatial overlays
2. Output metrics — `run_analysis.py --phase output_metrics` (+ `indirects`)
3. Features — `--phase features` → `normalize` → `correlation` → `feature_correlation` → `ablation`
4. Spatial — `analyze_spatial_occupancy.py`
5. Message creation — `analyze_message_creation_times.py`
6. TP validation — `validate_traffic_profiles.py`
7. Figures — `--phase figures_paper` + `run_figures_aggregated.py`
8. Tables — `--phase tables_paper`
9. Wiki — `build_wiki_research_reports.py` → `populate_wiki_paper.py`

## Quick simulation

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt
```

## Dashboard

```bash
./venv/bin/streamlit run scenarios/analysis/dashboard.py
```

## Current status

Pipeline documented; dashboard operational for corpus_v1 exploration.

## Pending items

Pin ONE commit hash in paper; document exact venv/requirements versions.

## Internal links

[15-Paper-Freeze-Checklist](15-Paper-Freeze-Checklist), [SCRIPTS_INDEX.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/SCRIPTS_INDEX.md)

## Paper usage

Reproducibility appendix.
