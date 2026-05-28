[Home](../Home.md)

# 08 — Running simulations

How to execute The ONE on base scenarios, `corpus_v1`, and `stress_controls`, and how batch tooling applies protocol/report overlays.

## Prerequisites

See [Installation](../03-installation/README.md). From repository root, `one.sh` must run The ONE and write reports under `reports/`.

## Smoke test (single base scenario)

```bash
./one.sh scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings
```

## Smoke test (corpus with traffic profile)

```bash
./one.sh scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings
```

## Batch runner: `run_all_scenarios.py`

Script: `scenarios/analysis/run_all_scenarios.py`  
Default corpus: `corpus_v1` under `scenarios/`.

### Flags (from `--help`, verified)

| Flag | Description |
|------|-------------|
| `--corpus CORPUS` | Corpus directory under `scenarios/` (default `corpus_v1`). Use `stress_controls` for the 30 stress files. |
| `--repo-dir PATH` | Repository root (default: parent of `scenarios/`). |
| `--dry-run` | List scenarios only; do not execute. |
| `--timeout SEG` | Per-scenario timeout in seconds (default **7200** = 2 h). |
| `--jobs N` | Parallel simulations (default 1). |
| `--extra-settings PATH` | Additional settings file(s), applied last; **repeatable**. Used for router and report overlays. |
| `--name-regex REGEX` | Filter paths by regex (`re.search`). |
| `--settings PATH` | Explicit `.settings` file(s); **repeatable**. |
| `--gui` | GUI mode (no batch jobs > 1). |
| `--family ID` | Family folder under corpus (e.g. `01_urban`); **repeatable** (OR). |
| `--tp TP` | Traffic profile filter (e.g. `TP07` or `7`); **repeatable** (OR). |
| `--scenario-base BASE` | Base name before `__TP`; **repeatable** (OR). |
| `--select-file PATH` | Selection file (`family:…`, `tp:…`, `base:…`, `regex:…`, or paths). |
| `--benchmark {core,stress,all}` | Filter by benchmark tier (`benchmark_definition.csv`). `core`=540 environmental; `stress`=30; `all` merges stress when `--corpus corpus_v1`. |
| `--exclude-deprecated` | Skip deprecated scenarios in benchmark definition. |
| `--estimate-runtime` | Print runtime estimate and exit. |
| `--reproducibility-log PATH` | Write JSON metadata (default `reports/reproducibility_metadata.json`). |

### Examples

```bash
# List urban TP07 (dry run)
python3 scenarios/analysis/run_all_scenarios.py --family 01_urban --tp TP07 --dry-run

# Run stress controls corpus
python3 scenarios/analysis/run_all_scenarios.py --corpus stress_controls --dry-run

# Epidemic overlay on one settings file
python3 scenarios/analysis/run_all_scenarios.py \
  --settings scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/protocol_overlays/router_epidemic.txt \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt
```

## Protocol overlays

Under `scenarios/analysis/protocol_overlays/`:

| File | Router |
|------|--------|
| `router_epidemic.txt` | Epidemic |
| `router_prophet.txt` | Prophet |
| `router_sprayandwait.txt` | Spray and Wait |
| `router_maxprop.txt` | MaxProp |

Pass with `--extra-settings` **after** the scenario `.settings` so overrides win.

## Report overlays

Under `scenarios/analysis/overlays/`:

| File | Purpose |
|------|---------|
| `routing_contact_reports_overrides.txt` | Routing / contact reports for benchmarking |
| `spatial_occupancy_reports_overrides.txt` | Spatial occupancy grid outputs |
| `created_messages_report_overrides.txt` | Created-messages timing reports |

## Analysis pipeline: `run_analysis.py`

```bash
python3 scenarios/analysis/run_analysis.py --help
```

| `--phase` | Typical outputs |
|-----------|-----------------|
| `features` | `data/features.csv`, `scenario_list.txt` |
| `features_report` | `reports/features_report.md` |
| `normalize` | `features_normalized.csv`, core/reduced feature sets |
| `correlation` | Pearson distance, clustering inputs |
| `feature_correlation` | 23×23 feature correlation |
| `ablation` | `ablation_metrics.csv` |
| `figures` | Exploratory figures |
| `figures_paper` | `figures/paper/main/`, `supplementary/` |
| `figures_aggregated` | Delegates to `run_figures_aggregated.py` |
| `tables_paper` | Paper tables under `figures/paper/tables/` |
| `output_metrics` | KPIs from `reports/*MessageStatsReport.txt` |
| `outputs` | Output metric tables |
| `indirects` | Indirect metric derivations |
| `all` | Full chain |

Other flags: `--corpus`, `--reports-dir` (default repo `reports/`), `--include-stress` / `--no-stress`, `--threshold`, `--strict`, `--out-dir`.

## Aggregated figures

```bash
python3 scenarios/analysis/run_figures_aggregated.py
```

Reads manifest and correlation/output CSVs → `figures/aggregated/`.

## Validation scripts (see SCRIPTS_INDEX)

Use **`scripts/validation/validate_corpus_benchmark.py`** for corpus benchmark checks.

| Script | Role |
|--------|------|
| `scripts/validation/validate_traffic_profiles.py` | TP validation artifacts |
| `scripts/validation/validate_corpus_benchmark.py` | Corpus benchmark checks |
| `scripts/validation/compute_useful_simulation_time.py` | Useful simulation time |
| `scripts/paper/analyze_traffic_profile_kpis.py` | TP KPI reports |

Full index: `scenarios/analysis/SCRIPTS_INDEX.md`.

## Recommended execution order

1. Install toolchain and build The ONE ([Installation](../03-installation/README.md)).
2. Run one **base** smoke test (`one.sh` on `base_scenarios/…`).
3. Run one **corpus_v1** smoke test with TP01.
4. Dry-run batch: `run_all_scenarios.py --dry-run` (confirm 540 or filtered count).
5. Run simulations for required tier (`--benchmark core` or explicit `--family`/`--tp`).
6. Apply **protocol overlay** + **report overlays** via `--extra-settings` for protocol comparison runs.
7. Run `stress_controls` separately if needed (`--corpus stress_controls`).
8. Run `run_analysis.py` phases (`features` → `correlation` → `output_metrics` → `figures_paper` as needed).
9. Run validation scripts and consult [Reproducibility checklist](../15-reproducibility-checklist/README.md).

## Outputs

- **Simulation:** `reports/` at repo root (`*_MessageStatsReport.txt`, connectivity, etc.).
- **Analysis:** `scenarios/analysis/data/`, `figures/`, `reports/` (derived).

## Related wiki

- [Repository structure](../04-repository-structure/README.md)
- [Traffic profiles](../07-traffic-profiles/README.md)
- [Protocol benchmarking](../09-protocol-benchmarking/README.md)
- [Reproducibility](../15-reproducibility-checklist/README.md)
- [SCRIPTS_INDEX](../../analysis/SCRIPTS_INDEX.md) (analysis tree)
