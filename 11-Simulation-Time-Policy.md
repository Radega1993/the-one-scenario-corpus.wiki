# Simulation time policy

**Status:** draft | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Define useful simulation duration and warmup.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| Policy | [simulation_time_policy.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/policies/simulation_time_policy.md) |
| Useful time CSV | `data/useful_simulation_time_metrics.csv` |
| Policy CSV | `data/simulation_time_policy.csv` |

## Methodological interpretation

Default `Scenario.endTime = 43200` s (12 h). **Useful time** (from connectivity): most scenarios show activity until near end.

**Policy:**
- Warmup: first **5%** of endTime excluded from message outcome metrics
- Analysis cutoff: **90%** of endTime for delivery/latency aggregates
- Extend endTime only after fixing mobility (not for oversized worlds)

## Current status

12 h default sufficient per useful_simulation_time analysis.

## Pending items

Per-family warmup overrides if needed.

## Internal links

[10-Message-Creation-Time](10-Message-Creation-Time), [12-Message-Analysis-Window](12-Message-Analysis-Window)

## Paper usage

Methods — simulation duration.
