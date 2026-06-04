# Installation

How to prepare a machine to run The ONE simulations and analysis scripts for this benchmark.

**Related:** [Home](Home) · [Maps](02-Maps-and-Map-Generation) · [Scenario Families](05-Scenario-Families) · [Usage](04-Usage)

## Purpose

This page describes how to install dependencies, install map assets, validate the scenario tree, and run a **smoke-test** simulation from a clean checkout. It does not modify scenarios or results — only documents the expected workflow.

## Requirements

| Requirement | Notes |
|-------------|--------|
| **OS** | Linux recommended (commands below assume bash). |
| **Java** | JDK required to compile and run The ONE (`javac` / `java` on `PATH`). |
| **Python** | Python 3 for `scenarios/analysis/` and `scenarios/setup/` scripts. |
| **Git** | To clone the repository. |
| **Bash** | For `one.sh`, `compile.sh`, `bootstrap_maps.sh`. |

Python packages for analysis (from repository root [`requirements.txt`](../../requirements.txt)) include among others: `pandas`, `numpy`, `matplotlib`, `scipy`, `streamlit`.

Map preparation additionally uses [`scenarios/setup/requirements_maps.txt`](../setup/requirements_maps.txt): `osmnx`, `shapely`, `geopandas`, `pyproj`, `networkx`.

Do not assume a fixed JDK version unless your environment documents one; compile with the project’s `compile.sh` and fix any compiler errors locally.

## Repository layout

From the repository root (`the-one/`):

```text
the-one/
├── one.sh                 # Run The ONE (batch or GUI)
├── compile.sh             # Compile simulator sources
├── requirements.txt       # Python deps (analysis / streamlit)
├── reports/               # Default The ONE report output (per .settings)
├── data/                  # Installed map WKT (after bootstrap --install)
└── scenarios/
    ├── base_scenarios/    # 45 base .settings (no TP)
    ├── corpus_v1/         # 540 environmental .settings (with TP)
    ├── stress_controls/   # 30 stress .settings (separate)
    ├── maps/wkt/          # Version-controlled canonical WKT
    ├── setup/             # Map pipeline and finalize scripts
    ├── analysis/          # run_all_scenarios.py, reports, figures
    └── .wiki-clone/       # This wiki
```

Paths in `.settings` refer to `data/{MapName}/` at runtime. Canonical sources live under `scenarios/maps/wkt/{MapName}/`.

## Java and The ONE Simulator

1. Compile (from repository root):

```bash
./compile.sh
```

2. Run one scenario:

```bash
./one.sh scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings
```

The ONE writes reports to the directory configured in each file (typically `reports/` at the repository root). Batch mode used by the corpus runner passes `-b 1` (no GUI).

## Python environment

A local venv under `scenarios/analysis/.venv` is used in development; it may not be committed.

```bash
cd scenarios/analysis
python3 -m venv .venv
source .venv/bin/activate
pip install -r ../../requirements.txt
```

For map regeneration only:

```bash
pip install -r ../setup/requirements_maps.txt
```

## Map assets

| Location | Role |
|----------|------|
| `scenarios/maps/wkt/{MapName}/` | Canonical WKT in git |
| `data/{MapName}/` | Copy used by The ONE at runtime |

Install maps into `data/`:

```bash
bash scenarios/setup/bootstrap_maps.sh --install
```

Optional validation / inventory (run from repository root):

```bash
python3 scenarios/setup/validate_maps.py
python3 scenarios/setup/build_map_assets_inventory.py --include-data
python3 scenarios/setup/validate_bus_routes.py
python3 scenarios/setup/validate_map_pois.py
python3 scenarios/setup/audit_route_usage.py
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py
```

Full OSM download and WKT generation (longer):

```bash
bash scenarios/setup/bootstrap_maps.sh
bash scenarios/setup/bootstrap_maps.sh --install
```

## Scenario folders

| Folder | Expected `.settings` count (verify locally) |
|--------|---------------------------------------------|
| `scenarios/base_scenarios/` | 45 |
| `scenarios/corpus_v1/` | 540 |
| `scenarios/stress_controls/` | 30 |

## Reports folders

| Path | Content |
|------|---------|
| `reports/` (repo root) | The ONE `MessageStatsReport`, connectivity, etc. |
| `scenarios/analysis/reports/` | Methodological reports, map validation, paper tables |
| `scenarios/analysis/data/` | Generated CSV metrics |
| `scenarios/analysis/figures/` | Analysis and paper figures |

Do not confuse simulator output under `reports/` with analysis artifacts under `scenarios/analysis/reports/`.

## First validation commands

From repository root:

```bash
find scenarios/base_scenarios -name "*.settings" | wc -l
find scenarios/corpus_v1 -name "*.settings" | wc -l
find scenarios/stress_controls -name "*.settings" | wc -l
ls scenarios/.wiki-clone/assets/maps/*.png
grep -rh 'mapFile1' scenarios/base_scenarios scenarios/corpus_v1 \
  | sed 's/.*= //' | sort -u
```

Expect **45**, **540**, and **30** respectively, and seven map preview PNGs under `scenarios/.wiki-clone/assets/maps/`.

## Running a smoke test

Single base urban scenario (no Traffic Profile block):

```bash
./one.sh scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings
```

Single corpus scenario (with TP):

```bash
./one.sh scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings
```

Ensure `data/HelsinkiDowntown/roads.wkt` exists (`bootstrap_maps.sh --install`) before running.

## Batch runs (`run_all_scenarios.py`)

Inspect supported options:

```bash
python3 scenarios/analysis/run_all_scenarios.py --help
```

Examples (flags verified in the script):

```bash
# List environmental corpus without running
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --dry-run

# One family
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --family 01_urban --dry-run

# Stress set only (separate corpus directory)
python3 scenarios/analysis/run_all_scenarios.py --corpus stress_controls --dry-run

# Single settings file
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --settings scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings
```

Default timeout per scenario: 7200 s (2 h); see `--timeout` in `--help`.

## Common problems

| Problem | What to check |
|---------|----------------|
| `java: command not found` | Install JDK; verify `java -version`. |
| `SimMap is not fully connected` | Regenerate or reinstall maps; run `validate_maps.py`. |
| Map file not found | Run `bash scenarios/setup/bootstrap_maps.sh --install`; paths must be `data/{MapName}/roads.wkt`. |
| Empty reports after run | Scenario timeout (`--timeout`); disk permissions on `reports/`. |
| Analysis script import errors | Activate venv; `pip install -r requirements.txt` from repo root. |
| Wrong report directory | `Report.reportDir` in `.settings` vs analysis expecting `scenarios/analysis/reports/`. |
| Very long runs | Use `--dry-run`, `--family`, `--tp`, or `--settings` to subset; stress scenarios are intentionally heavy. |

**Legacy note:** older docs or examples may reference `HelsinkiMedium` or `corpus_v2`. The active corpus uses `HelsinkiDowntown`, `ManhattanMidtownGrid`, etc., and **`corpus_v1`** + **`stress_controls`**.

## Reproducibility checklist

- [ ] Repository cloned
- [ ] Java available; `./compile.sh` succeeds
- [ ] Python venv created; `requirements.txt` installed
- [ ] Maps installed to `data/` (`bootstrap_maps.sh --install`)
- [ ] Settings counts: 45 / 540 / 30
- [ ] Smoke test: `./one.sh` on one base scenario completes
- [ ] Reports appear under configured `reports/` directory
- [ ] (Optional) Wiki map PNGs present in `scenarios/.wiki-clone/assets/maps/`
- [ ] (Optional) Analysis scripts run from `scenarios/analysis/` with venv active

For full benchmark regeneration and paper figures, see [Usage — Reproducibility notes](04-Usage#reproducibility-notes).
