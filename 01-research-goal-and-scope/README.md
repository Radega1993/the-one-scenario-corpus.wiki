[Home](../Home.md)

# 01 — Research goal and scope

## Purpose

Define what this benchmark is for: **fair, reproducible comparison of DTN/OppNet routing protocols** under controlled synthetic conditions, not replication of a specific real deployment.

## Goals

- **Protocol comparison** under identical scenario + traffic profile + analysis window when benchmarking.
- **Scenario diversity** across six environmental families (mobility, map, host structure) plus a separate stress/control tier.
- **Traffic diversity** via twelve canonical traffic profiles (TP01–TP12) applied uniformly to environmental bases.
- **No real-world traces** — mobility and message generation are synthetic; maps are fixed WKT grids or OSM-derived layouts documented in section 05.

## In scope (paper)

- `corpus_v1` (540 environmental settings), `stress_controls` (30), and `base_scenarios` (45 structural templates).
- Analysis pipeline under `scenarios/analysis/` and The ONE reports under repository `reports/`.

## Out of scope / separate tier

- **Stress lab:** `stress_controls/` and aggressive TPs (TP10, TP05) — used for sensitivity and overload, not as environmental families.

## Related wiki

- [Benchmark methodology](../02-benchmark-methodology/README.md)
- [Scenario families](../06-scenario-families/README.md)
- [Traffic profiles](../07-traffic-profiles/README.md)
- [Known limitations](../16-known-limitations/README.md)
