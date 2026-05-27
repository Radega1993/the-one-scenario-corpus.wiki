# Message analysis window

**Status:** aligned with canonical policy | **Updated:** 2026-05-24

## Purpose

Which messages to include when aggregating routing metrics for paper tables and protocol comparison.

## Canonical policy (corpus_v1)

**Authoritative document:** [message_analysis_window_policy.md](../analysis/reports/canonical/message_analysis_window_policy.md)

| Rule | Value |
|------|--------|
| Primary window | Full simulation: `valid_start=0`, `valid_end=endTime` |
| Primary metrics | `delivery_ratio`, `latency_mean`, `overhead_ratio`, `drop_ratio` over **all** created messages |
| Optional sensitivity | Exclude messages with `creation_time >= 0.9 × endTime` (appendix only) |
| Global warmup | **Not** applied in primary results (5% warmup reserved for sensitivity) |
| TP07 | Burst exception — early traffic concentration by design |
| TP10 | Stress tier — report separately from main-tier claims |

Per-scenario decisions: `analysis/data/message_analysis_window_policy.csv` (720 rows).

## Methodological interpretation

Late messages in the last 10% of simulation time have limited remaining delivery opportunity. This is a **structural effect** (~10% of messages for full-window TPs), documented in the canonical report — not a simulation bug.

Protocol comparisons must use the **same window policy** across routers on identical scenario keys.

## Current status

- Policy **documented** and CSV **generated** for all 720 scenarios.
- `output_metrics.csv` uses MessageStatsReport aggregates (full window unless pipeline filter added later).
- Before claiming TTL-filtered metrics, re-run extraction with an explicit window implementation.

## Internal links

[09-Message-Creation-Time](09-Message-Creation-Time), [10-Simulation-Time-Policy](10-Simulation-Time-Policy), [12-Benchmark-Protocol-Comparison](12-Benchmark-Protocol-Comparison), [14-Paper-Freeze-Checklist](14-Paper-Freeze-Checklist)

## Paper usage

Methods — message metrics and fairness; Supplementary — optional censored-end sensitivity.
