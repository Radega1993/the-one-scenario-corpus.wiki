# Usage

**Related:** [Home](Home) · [Installation](03-Installation) · [Maps](02-Maps-and-Map-Generation) · [Scenario Families](05-Scenario-Families) · [Traffic Profiles](06-Traffic-Profiles)

## Purpose

This page documents how to run:

- individual The ONE simulations (`one.sh`);
- batch simulation over `base_scenarios/`, `corpus_v1/`, or `stress_controls/`;
- routing protocol and report overlays;
- the Python analysis pipeline (`run_analysis.py`);
- aggregated figures and validation scripts;
- the optional Streamlit dashboard.

It is a practical guide. For installation and map setup, see [Installation](03-Installation) and [Maps](02-Maps-and-Map-Generation).

**Python:** Prefer `venv/bin/python` for analysis scripts when system Python lacks `pandas`, `scipy`, or `matplotlib`. `python3` is fine for `run_all_scenarios.py` if the environment is already set up.

**Batch mode:** `run_all_scenarios.py` runs The ONE in **batch** mode by default (`one.sh -b 1`, no GUI). Use `--gui` only for visual debugging (single job, timeout ignored).

## Before you start

Read first:

- [03-Installation.md](03-Installation) — Java, Python, maps, smoke test;
- [02-Maps-and-Map-Generation.md](02-Maps-and-Map-Generation) — map assets per family.

From the **repository root** (`the-one/`), check:

```bash
pwd
ls one.sh
ls scenarios/base_scenarios
ls scenarios/corpus_v1
ls scenarios/stress_controls
```

Expect `one.sh` at the root and the three scenario trees above. Map files must be installed under `data/{MapName}/` (see Installation).

## Scenario folders

| Folder | Role |
|--------|------|
| `scenarios/base_scenarios/` | Base environmental scenarios **without** Traffic Profiles (45 `.settings`) |
| `scenarios/corpus_v1/` | Main paper corpus: each base × TP01–TP12 (540 `.settings`, families `01_urban`–`06_social`) |
| `scenarios/stress_controls/` | Protocol stress/control on `ControlCompactGrid` (30 `.settings`; **not** part of the environmental paper corpus) |

**Counts:** 45 + 540 + 30 = **615** settings files. Paper simulation set for protocol comparison: **570** (540 environmental + 30 stress).

**Families:** six environmental families plus one stress/control family (`07_stress_controls`). Do not count stress as a seventh environmental family.

## Running one scenario with The ONE

Single corpus scenario (mobility + traffic profile):

```bash
./one.sh scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings
```

Single base scenario (mobility only, no TP block):

```bash
./one.sh scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings
```

The ONE writes raw reports under:

```text
reports/
```

at the repository root (e.g. `*_MessageStatsReport.txt`, connectivity reports). Paths are set in each `.settings` file.

## Running simulations with the batch runner

Script: `scenarios/analysis/run_all_scenarios.py`

Inspect options (always verify before documenting new flags):

```bash
python3 scenarios/analysis/run_all_scenarios.py --help
```

| Flag | Description |
|------|-------------|
| `--corpus CORPUS` | Corpus under `scenarios/` (default: `corpus_v1`). Also: `base_scenarios`, `stress_controls` |
| `--dry-run` | List scenarios only; do not run |
| `--jobs N` | Parallel simulations (default: 1) |
| `--timeout SEG` | Per-scenario timeout in seconds (default: **7200** = 2 h) |
| `--extra-settings PATH` | Additional settings applied **last**; repeatable (protocol/report overlays) |
| `--family ID` | Filter by family folder (e.g. `01_urban`); repeatable (OR) |
| `--tp` / `--traffic-profile TP` | Filter by traffic profile (e.g. `TP07` or `7`); repeatable (OR) |
| `--scenario-base BASE` | Filter by base name before `__TP`; repeatable (OR) |
| `--name-regex REGEX` | Filter paths with `re.search` |
| `--settings PATH` | Explicit `.settings` file(s); repeatable |
| `--select-file PATH` | Selection file (see below) |
| `--benchmark {core,stress,all}` | Filter by `benchmark_definition.csv` tier |
| `--exclude-deprecated` | Skip deprecated scenarios |
| `--estimate-runtime` | Print runtime estimate and exit |
| `--reproducibility-log PATH` | Write JSON metadata (default: `reports/reproducibility_metadata.json`) |
| `--gui` | GUI mode (no `--jobs>1`; ignores timeout) |
| `--repo-dir PATH` | Repository root (default: parent of `scenarios/`) |

**Examples:**

```bash
# Full environmental corpus (540)
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1

# Parallel with default timeout
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --jobs 4 --timeout 7200

# Dry-run: list only
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --dry-run

# Stress/control corpus (30)
python3 scenarios/analysis/run_all_scenarios.py --corpus stress_controls
```

With `--corpus corpus_v1`, `--benchmark all` merges the 30 stress scenarios from `stress_controls/`. Use `--corpus stress_controls` to run only stress cases.

## Selecting what to run

### Run the base scenarios

45 files under `scenarios/base_scenarios/` (no TP suffix):

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus base_scenarios --dry-run
python3 scenarios/analysis/run_all_scenarios.py --corpus base_scenarios --jobs 2
```

Or a single file:

```bash
python3 scenarios/analysis/run_all_scenarios.py \
  --settings scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings
```

### Run the main corpus

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1
```

Environmental benchmark only (540):

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --benchmark core
```

### Run a single family

Example: urban family (`01_urban`, map `HelsinkiDowntown`):

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --family 01_urban --dry-run
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --family 01_urban --jobs 2
```

### Run a single Traffic Profile

Example: TP03 (many small messages) across all families:

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --tp TP03 --dry-run
```

Example: TP07 (burst window):

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --tp TP07
```

Combine family and TP:

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --family 01_urban --tp TP01
```

### Run stress/control scenarios

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus stress_controls --dry-run
python3 scenarios/analysis/run_all_scenarios.py --corpus stress_controls
```

Or from `corpus_v1` with benchmark tier:

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --benchmark stress
```

### Run a custom selection file

Create a text file, e.g. `scenarios/analysis/my_selection.txt`:

```text
# Explicit paths (relative to repo root or absolute)
scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings

# Or selectors (see lib/scenario_select.py)
family:01_urban
tp:TP07
base:U1_CBD_Commuting_HelsinkiDowntown
regex:01_urban/.*TP03
```

Run:

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --select-file scenarios/analysis/my_selection.txt --dry-run
```

Filter by name regex without a file:

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --name-regex 'U1_CBD.*__TP03' --dry-run
```

Filter by scenario base (all 12 TPs for one base):

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --scenario-base R2_VillagesTrails_InterVillage --dry-run
```

Run several explicit settings files (repeatable `--settings`):

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 \
  --settings scenarios/corpus_v1/04_rural/R2_VillagesTrails_InterVillage__TP05_CriticalTTL.settings \
  --settings scenarios/corpus_v1/04_rural/R2_VillagesTrails_InterVillage__TP08_HubTarget.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 2 --timeout 21600
```

## Simulation preset for analysis and wiki

Standard stack for routing KPIs, spatial grids, and family wiki pages (both report overlays, order matters):

```bash
python3 scenarios/analysis/run_all_scenarios.py \
  --corpus corpus_v1 \
  --settings scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

Variants:

- Whole family: `--family 01_urban`
- Subset: `--name-regex 'S1_StrongCommunities.*__TP'`
- One base × 12 TPs: `--scenario-base S1_StrongCommunities_LimitedMixing`
- Long runs: raise `--timeout` (e.g. `104000` for heavy scenarios)

## Routing protocol overlays

Protocol overlays live under `scenarios/analysis/protocol_overlays/`:

| File | Protocol |
|------|----------|
| `router_epidemic.txt` | Epidemic |
| `router_prophet.txt` | Prophet |
| `router_sprayandwait.txt` | Spray and Wait |
| `router_maxprop.txt` | MaxProp |

Report overlays (extra `Report.*` settings) under `scenarios/analysis/overlays/`:

| File | Purpose |
|------|---------|
| `routing_contact_reports_overrides.txt` | Routing / contact reports for benchmarking |
| `spatial_occupancy_reports_overrides.txt` | Spatial occupancy grid CSVs |
| `created_messages_report_overrides.txt` | Created-messages timing reports |

**How it works:**

- The `.settings` file defines mobility, map, and **traffic** (TP).
- `--extra-settings` files are appended **at the end**; later keys override earlier ones.
- Use the same scenario + TP and swap only the protocol overlay for fair comparison.

Example (Prophet + routing contact reports):

```bash
python3 scenarios/analysis/run_all_scenarios.py \
  --corpus corpus_v1 \
  --family 01_urban --tp TP01 \
  --extra-settings scenarios/analysis/protocol_overlays/router_prophet.txt \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --dry-run
```

## Report generation

| Folder | Content |
|--------|---------|
| `reports/` | Raw The ONE simulation output (`*_MessageStatsReport.txt`, connectivity, spatial grids, etc.) |
| `scenarios/analysis/data/` | CSVs produced by analysis (features, correlation, KPIs) |
| `scenarios/analysis/reports/` | Methodological and validation Markdown/TXT reports |
| `scenarios/analysis/figures/` | Generated plots (exploratory and paper) |
| `scenarios/.wiki-clone/` | This wiki |

Do not confuse `reports/` (simulator) with `scenarios/analysis/reports/` (derived documentation).

## Analysis pipeline

Script: `scenarios/analysis/run_analysis.py`

Use the project virtualenv if system Python lacks dependencies (`pandas`, `scipy`, `matplotlib`):

```bash
venv/bin/python scenarios/analysis/run_analysis.py --help
```

Pipeline text reports are written under **`scenarios/analysis/reports/pipeline/`**. The canonical diversity summary is **`scenarios/analysis/reports/RESULTADOS_ACTUALES.md`**.

For methodology and figures, see **[Diversity and Correlation Demonstration](07-Diversity-and-Correlation-Demonstration)**.

| `--phase` | Typical outputs |
|-----------|-----------------|
| `features` | `data/features.csv`, `scenario_list.txt` |
| `features_report` | `reports/pipeline/features_report.md` |
| `normalize` | `features_normalized.csv`, core/reduced feature sets |
| `correlation` | Pearson/Spearman, distances, clustering CSVs |
| `feature_correlation` | Feature–feature correlation (23×23) |
| `ablation` | `ablation_metrics.csv` |
| `figures` | Exploratory histograms/heatmaps (`by_space/`) |
| `figures_paper` | `figures/paper/main/`, `supplementary/` |
| `figures_aggregated` | Delegates to `run_figures_aggregated.py` |
| `tables_paper` | Tables under `figures/paper/tables/` |
| `output_metrics` | KPIs from `reports/*MessageStatsReport.txt` |
| `outputs` | Output-metric correlation tables |
| `indirects` | Indirect metric derivations |
| `all` | Full chain (includes simulation-derived phases) |

**Diversity / correlation regeneration** (`corpus_v1`, default **540** scenarios, `--no-stress`):

```bash
PY=venv/bin/python
for phase in features features_report normalize correlation feature_correlation ablation figures figures_paper tables_paper; do
  $PY scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase "$phase"
done
```

**Other examples:**

```bash
venv/bin/python scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase features
venv/bin/python scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase normalize
venv/bin/python scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase correlation
venv/bin/python scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase output_metrics
```

Prefer **specific phases** over `--phase all` when you only need diversity validation (avoids `output_metrics`, `outputs`, `indirects`).

Additional options: `--reports-dir` (default repo `reports/`), `--include-stress` / `--no-stress`, `--threshold`, `--strict`, `--out-dir`, `--fdr-alpha`, `--include-full-heatmaps` (force N×N heatmaps when n>100), `--include-block-heatmap` (with `--phase figures_aggregated` or `run_figures_aggregated.py`).

Paper figures (environmental corpus only by default):

```bash
python3 scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase figures_paper
python3 scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase tables_paper
```

## Figures and tables

Aggregated figures by family / TP / base:

```bash
python3 scenarios/analysis/run_figures_aggregated.py --corpus corpus_v1
```

Optional block heatmap (large):

```bash
python3 scenarios/analysis/run_figures_aggregated.py --corpus corpus_v1 --include-block-heatmap
```

Output directory: `scenarios/analysis/figures/aggregated/`.

## Spatial occupancy analysis

Script: `scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py`

Requires spatial grid CSVs in `reports/` (use `spatial_occupancy_reports_overrides.txt` during simulation — see [Simulation preset for analysis and wiki](#simulation-preset-for-analysis-and-wiki)).

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py --help
```

| Flag | Default | Purpose |
|------|---------|---------|
| `--reports-dir` | `reports` | Simulator output directory |
| `--corpus` | `corpus_v1` | Corpus under `scenarios/` |
| `--manifest` | `scenarios/<corpus>/manifest.csv` | Explicit manifest path |
| `--families` | — | Comma-separated family ids (e.g. `02_campus,06_social`) |
| `--name-regex` | — | Subset by `scenario_name`; merges into existing CSVs |
| `--zoom-mode` | `roads` | Right panel: `visited`, `map_bbox`, or `roads` |
| `--primary-metric` | `coverage_road_cells_pct` | Primary metric for titles |
| `--heatmap-layout` | `dual` | `dual`, `full`, or `zoom` |
| `--skip-heatmaps` | off | Update metrics CSV only (no PNG) |
| `--heatmap-linear` | off | Linear colour scale (default log) |
| `--heatmap-no-roads` / `--heatmap-no-underlay` | off | Disable WKT roads or GUI underlay |
| `--output-data` / `--output-figures` | `analysis/data`, `analysis/figures` | Output directories |

**Full corpus** (recommended manifest + road zoom):

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --zoom-mode roads
```

**One family:**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --families 06_social \
  --zoom-mode roads
```

**Single scenario** (merges into existing metrics CSV):

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --name-regex 'C1_Campus_ClassChange__TP08_HubTarget' \
  --zoom-mode roads
```

**Metrics only** (faster):

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports --manifest scenarios/corpus_v1/manifest.csv \
  --families 01_urban --skip-heatmaps
```

Typical outputs:

- `scenarios/analysis/data/spatial_occupancy_metrics.csv` — **`coverage_road_cells_pct`** (primary), `coverage_world_pct`, map bbox, buffers 10/15/25 m
- `scenarios/analysis/data/spatial_coverage_timeseries.csv` — enriched per-bin metrics when `NodePositionReport` exists and is non-empty
- Heatmaps under `scenarios/analysis/figures/spatial_heatmaps/`
- Reports under `scenarios/analysis/reports/spatial/`

Wiki: [08-Spatial-Occupancy](08-Spatial-Occupancy). Spatial occupancy measures where nodes spend time on the map; it is **not** the same as contact connectivity.

## Wiki family pages

After simulations and spatial analysis, regenerate family documentation under `scenarios/.wiki-clone/`:

```bash
venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 02_campus
```

Omit `--family` to process all environmental families (`02_campus` … `06_social`; pass `--family 01_urban` for urban). The script copies heatmaps to `assets/{family}/heatmaps/` and rebuilds tables from `manifest.csv`, `output_metrics.csv`, and `spatial_occupancy_metrics.csv`.

**Typical chain:** sim (dual overlays) → `analyze_spatial_occupancy` → `wiki_generate_family_pages` → optional `run_analysis --phase output_metrics` to refresh routing KPIs in tables.

## Traffic profile validation

Script: `scenarios/analysis/scripts/validation/validate_traffic_profiles.py`

```bash
python3 scenarios/analysis/scripts/validation/validate_traffic_profiles.py --corpus corpus_v1
```

Checks that corpus `.settings` match canonical TP01–TP12 definitions and can summarize benchmark metrics. See [Traffic Profiles](06-Traffic-Profiles) and `scenarios/analysis/reports/validation/tp_validation_report.md`.

## Message creation-time audit

Script: `scenarios/analysis/scripts/validation/analyze_message_creation_times.py`

```bash
python3 scenarios/analysis/scripts/validation/analyze_message_creation_times.py --help
python3 scenarios/analysis/scripts/validation/analyze_message_creation_times.py
python3 scenarios/analysis/scripts/validation/analyze_message_creation_times.py --use-reports
```

Audits when messages are created (full simulation vs burst windows). Outputs include:

- `scenarios/analysis/data/message_creation_time_summary.csv`
- `scenarios/analysis/reports/validation/message_creation_time_audit.md`
- Figures under `scenarios/analysis/figures/`

## Dashboard

Exploratory UI (not the primary paper artifact):

```bash
streamlit run scenarios/analysis/dashboard.py
```

Run from the repository root after installing Python dependencies (`requirements.txt`). Useful for browsing CSVs and figures locally.

Interactive menu (optional): `python3 scenarios/analysis/analysis_menu.py`.

## Recommended execution recipes

1. **Smoke test** — one base + one corpus scenario ([Installation](03-Installation)):
   ```bash
   ./one.sh scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings
   ./one.sh scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings
   ```

2. **One family** — dry-run then run:
   ```bash
   python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --family 01_urban --dry-run
   python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --family 01_urban --jobs 2
   ```

3. **Full environmental corpus** (540):
   ```bash
   python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --jobs 4 --timeout 7200
   ```

4. **Stress controls** (30):
   ```bash
   python3 scenarios/analysis/run_all_scenarios.py --corpus stress_controls
   ```

5. **Full analysis** (after simulations):
   ```bash
   python3 scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase all
   ```

6. **Paper figures**:
   ```bash
   python3 scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase figures_paper
   python3 scenarios/analysis/run_analysis.py --corpus corpus_v1 --phase tables_paper
   ```

7. **Pre-freeze validation**:
   ```bash
   python3 scenarios/analysis/scripts/validation/validate_traffic_profiles.py --corpus corpus_v1
   python3 scenarios/analysis/scripts/validation/audit_settings.py --corpus-dir scenarios/corpus_v1
   ```

8. **Family wiki documentation** (after sim + spatial):
   ```bash
   python3 scenarios/analysis/run_all_scenarios.py --corpus corpus_v1 --family 02_campus \
     --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
     --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
     --jobs 2 --timeout 21600
   venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
     --reports-dir reports --manifest scenarios/corpus_v1/manifest.csv --families 02_campus --zoom-mode roads
   venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 02_campus
   ```

## Output folders

| Path | Role |
|------|------|
| `reports/` | The ONE per-run reports |
| `scenarios/analysis/data/` | Feature matrices, correlations, validation CSVs |
| `scenarios/analysis/reports/` | Validation and canonical methodology reports |
| `scenarios/analysis/figures/` | Plots (including `paper/` and `aggregated/`) |
| `scenarios/.wiki-clone/` | Wiki |

## Troubleshooting

| Issue | What to check |
|-------|----------------|
| **Timeouts** | Default 2 h per scenario (`--timeout`). Epidemic + TP03/TP10 on dense scenarios often need more time or fewer parallel jobs. |
| **High copy count** | TP03, TP10 increase relays; reduce `--jobs` or filter with `--tp` / `--family`. |
| **WKT not found** | Run `scenarios/setup/bootstrap_maps.sh --install`; verify `MapBasedMovement.mapFile1` in `.settings`. |
| **Stale reports** | `reports/` mixes runs from different protocols; archive or use clean output dir before protocol comparisons. |
| **Base vs corpus** | `base_scenarios/` has no `__TPxx_` suffix; KPI scripts expect corpus paths with TP. |
| **Overlay order** | Protocol overlay must come via `--extra-settings` **after** the scenario file; order matters when repeating flags. |
| **Java heap** | Large scenarios: increase JVM memory in `one.sh` / compile settings if you see `OutOfMemoryError`. |
| **Empty reports after timeout** | Runner kills the process; re-run that scenario or increase `--timeout`. |
| **Empty `NodePositionReport.csv`** | Often a killed or incomplete run (0-byte file). Delete stale CSV or re-simulate; spatial analysis skips empty files but multi-metric timeseries replay may be incomplete. |

## Reproducibility notes {#reproducibility-notes}

- Record git commit and use `--reproducibility-log` on batch runs when publishing results.
- Hold constant: same `.settings`, same TP, same analysis window policy, same protocol overlay stack when comparing routers.
- Environmental benchmark: `corpus_v1` (540). Stress tier: `stress_controls` (30) — document separately in the paper.
- See [Traffic Profiles](06-Traffic-Profiles) for message-window policy (especially TP07 burst).
