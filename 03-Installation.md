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
    ├── maps/wkt/          # Version-controlled canonical WKT
    ├── setup/             # Map pipeline (bootstrap, validate, calibrate)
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
python3 scenarios/setup/audit_world_size_settings.py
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
ls scenarios/.wiki-clone/assets/maps/*.png
grep -rh 'mapFile1' scenarios/base_scenarios scenarios/corpus_v1 \
  | sed 's/.*= //' | sort -u
```

Expect **45**, **540**, and six map preview PNGs under `scenarios/.wiki-clone/assets/maps/`.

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

# Single settings file
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --settings scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings
```

Default timeout per scenario: 7200 s (2 h); see `--timeout` in `--help`.

## Setting up on another device

Use this workflow when moving the benchmark to a new laptop, server, or teammate machine. **OpenStreetMap is not required** if the clone includes `scenarios/maps/wkt/` (the normal case).

| Step | Command / note |
|------|----------------|
| Clone | `git clone <repo-url> the-one && cd the-one` |
| Java | `./compile.sh` from repository root |
| Python | `cd scenarios/analysis && python3 -m venv .venv && source .venv/bin/activate && pip install -r ../../requirements.txt` |
| Maps (fast) | `bash scenarios/setup/bootstrap_maps.sh --install` — copies canonical WKT to `data/`; no `osmnx` |
| Maps (regenerate WKT only) | `pip install -r scenarios/setup/requirements_maps.txt` then full `bash scenarios/setup/bootstrap_maps.sh` + `--install` |
| Verify | `find scenarios/base_scenarios -name '*.settings' \| wc -l` → **45**; `find scenarios/corpus_v1 -name '*.settings' \| wc -l` → **540** |
| Validate maps | `python3 scenarios/setup/validate_maps.py` (six active maps should PASS) |
| Optional | `python3 scenarios/setup/audit_world_size_settings.py` — cross-check `worldSize` vs `scenarios/analysis/data/world_size_calibration.csv` |
| Smoke (base) | `./one.sh scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings` |
| Smoke (corpus) | `./one.sh scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings` |

Run all commands from the **repository root** unless noted otherwise. The ONE and analysis scripts expect `data/{MapName}/` paths relative to that root.

### Scenario auxiliary routes (R2 / S1 / S6)

The full **540** corpus is simulable when auxiliary route WKT for bases `R2_VillagesTrails_InterVillage`, `S1_StrongCommunities_LimitedMixing`, and `S6_FamilyGroups_LocalRoutines` are present (22 files under `scenarios/maps/wkt/`).

On a fresh clone, generate and install them (does **not** modify `roads.wkt`, POIs, or family semantic routes):

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/generate_scenario_aux_routes.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/validate_scenario_geometry.py --tree base
```

Re-simulate only those 36 TP variants:

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --scenario-base R2_VillagesTrails_InterVillage \
  --scenario-base S1_StrongCommunities_LimitedMixing \
  --scenario-base S6_FamilyGroups_LocalRoutines \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 4 --timeout 210600
```

## Common problems

| Problem | What to check |
|---------|----------------|
| `java: command not found` | Install JDK; verify `java -version`. |
| `SimMap is not fully connected` | Regenerate or reinstall maps; run `validate_maps.py`. |
| Map file not found | Run `bash scenarios/setup/bootstrap_maps.sh --install`; paths must be `data/{MapName}/roads.wkt`. |
| Empty reports after run | Scenario timeout (`--timeout`); disk permissions on `reports/`. |
| Analysis script import errors | Activate venv; `pip install -r requirements.txt` from repo root. |
| Wrong report directory | `Report.reportDir` in `.settings` vs analysis expecting `scenarios/analysis/reports/`. |
| Very long runs | Use `--dry-run`, `--family`, `--tp`, or `--settings` to subset; TP03/TP10 on dense scenarios are often heavy. |
| `pip` / venv errors during bootstrap | Install maps manually: `mkdir -p data && cp -r scenarios/maps/wkt/* data/` (same layout as `--install`). |
| Missing auxiliary route WKT (R2/S1/S6) | Run `generate_scenario_aux_routes.py --apply --install` (see [Scenario auxiliary routes](#scenario-auxiliary-routes-r2--s1--s6)). |

## Reproducibility checklist

- [ ] Repository cloned; shell cwd is repository root for `./one.sh` and setup scripts
- [ ] Java available; `./compile.sh` succeeds
- [ ] Python venv created; `requirements.txt` installed
- [ ] Maps installed to `data/` (`bootstrap_maps.sh --install` or manual copy from `scenarios/maps/wkt/`)
- [ ] Settings counts: 45 / 540
- [ ] `validate_maps.py` PASS for six environmental maps
- [ ] Smoke test: `./one.sh` on one base scenario completes
- [ ] Simulator reports under `reports/` (repo root) — do not edit by hand
- [ ] Analysis methodology under `scenarios/analysis/reports/` — regenerated by scripts, not hand-edited
- [ ] (Optional) Wiki map PNGs present in `scenarios/.wiki-clone/assets/maps/`
- [ ] (Optional) Analysis scripts run from `scenarios/analysis/` with venv active

For full benchmark regeneration and paper figures, see [Usage — Reproducibility notes](04-Usage#reproducibility-notes).