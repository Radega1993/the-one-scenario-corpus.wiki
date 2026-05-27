# Output metrics

**Status:** needs validation | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Define routing benchmark metrics from simulation outputs.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| Output CSV | `data/output_metrics.csv` (**570 rows**) |
| Indirect (Diego-style) | `data/indirect_features_diego.csv` |
| Review | [evaluation_metrics_review.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/validation/evaluation_metrics_review.md) |
| Diagnosis | [scenario_diagnosis.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/validation/scenario_diagnosis.md) |
| Paper tables | [figures/paper/tables/](https://github.com/Radega1993/the-one-scenario-corpus/tree/main/scenarios/analysis/figures/paper/tables/) |

**Primary metrics (protocol comparison):**

| Metric | Source |
|--------|--------|
| delivery_ratio | MessageStatsReport |
| latency_mean | MessageStatsReport |
| overhead_ratio | MessageStatsReport |
| drop_ratio | derived (dropped/created) |

**Secondary:** hopcount_avg, created, started, relayed, delivered  
**Diagnostic (context only):** total_encounters, spatial coverage — do not rank protocols on these alone.

## Methodological interpretation

Output metrics measure **routing protocol performance** under each scenario×TP combination. They depend on the default router (EpidemicRouter in baseline runs) and are intended for **benchmark comparison**, not empirical realism claims.

Highlights (570 scenarios): zero delivery in structural cases (TP12), misconfiguration (R1/R11), short TTL; TP04 highest drops/overhead (stress); campus TP01 often high delivery (~0.8+).

## Current status

570/570 rows in output_metrics.csv; indirect features available.

## Pending items

Apply message analysis window filter before protocol comparison; add hopcount to CSV export if needed.

## Internal links

[12-Message-Analysis-Window](12-Message-Analysis-Window), [13-Benchmark-Protocol-Comparison](13-Benchmark-Protocol-Comparison)

## Paper usage

Methods — metrics; Results tables.
