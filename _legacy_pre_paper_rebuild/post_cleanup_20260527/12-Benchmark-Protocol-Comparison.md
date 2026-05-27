# Benchmark protocol comparison

**Status:** policy ready, simulations pending | **Updated:** 2026-05-24

## Purpose

How to compare routing protocols fairly on corpus_v1.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| KPI policy (canonical) | [protocol_benchmark_kpi_policy.md](../analysis/reports/canonical/protocol_benchmark_kpi_policy.md) |
| KPI definitions CSV | [protocol_benchmark_kpi_definitions.csv](../analysis/data/protocol_benchmark_kpi_definitions.csv) |
| Benchmark splits | `corpus_v1/manifest_revision.csv` |
| Protocol overlays | `analysis/protocol_overlays/` |
| Epidemic baseline | 720 simulations in `corpus_v1/` |

**Prerequisites:** [message_analysis_window_policy.md](../analysis/reports/canonical/message_analysis_window_policy.md) (full-window primary).

## Methodological interpretation

1. **Subset:** `benchmark_split=main` (TP01–TP08, viable bases); exclude `error_probable` and `configuracion_sospechosa` from main rankings.
2. **Fixed settings:** same mobility, map, TP; only `Group.router` changes via overlay files.
3. **Metrics:** core-4 — `delivery_ratio`, `overhead_ratio`, `latency_mean`, `drop_ratio` (see KPI policy).
4. **Window:** full simulation primary; optional 0.9×endTime censor in appendix only.
5. **Runs:** Epidemic complete; PRoPHET / MaxProp / SprayAndWait **pending** (`status=pending` in definitions CSV).

**Stress tier** (TP04, TP05, TP09, TP10): report separately. **Control tier** (TP12): partition validation, not delivery leaderboard.

## Current status

- Epidemic reference corpus: **720** scenarios.
- Policy and definitions CSV: **generated** (2026-05-24).
- Multi-protocol batch: **not yet executed**.

## Pending items

1. Re-simulate any missing Epidemic outputs (S1 TP03/TP11 if needed).
2. Run `run_all_scenarios.py` with protocol overlays on `main` split.
3. Regenerate `output_metrics.csv` per protocol manifest extension (future).

## Internal links

[07-Output-Metrics](07-Output-Metrics), [11-Message-Analysis-Window](11-Message-Analysis-Window), [14-Paper-Freeze-Checklist](14-Paper-Freeze-Checklist)

## Paper usage

Methods — protocol comparison; Results (after multi-protocol runs).
