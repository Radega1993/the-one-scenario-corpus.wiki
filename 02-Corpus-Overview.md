# Corpus overview

**Status:** stable | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Describe corpus versions, scale, and versioning policy.

## Relevant data and paths

| Layer | Scenarios | Path | Role |
|-------|----------:|------|------|
| **base_scenarios** | 45 | `scenarios/base_scenarios/` | Structural mobility bases (no `__TP`); families 01–06 |
| **corpus_v1** | 540 | `scenarios/corpus_v1/` | Environmental benchmark with Traffic Profiles |
| **stress_controls** | 30 | `scenarios/stress_controls/` | Stress/control laboratory (TP01 + TP10 only) |
| legacy archive | 60 | `scenarios/_archive/legacy_corpus_v1_pre_rename/` | Pre-rename mobility corpus |
| dropped | 10 | `scenarios/corpus_dropped_v1/` | Archived v1 scenarios |

**Manifests:** `corpus_v1/manifest.csv`, `stress_controls/manifest.csv`, combined `analysis/data/corpus_v1_combined_manifest.csv`  
**Revision sidecar:** `manifest_revision.csv` per directory (`benchmark_split`: main / stress / control)  
**TP definitions:** `lib/traffic_profile_generator.py`  
**Changelog:** [corpus_reorganization_final_report.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/corpus_reorganization_final_report.md)

The retired legacy benchmark name is now split into `corpus_v1` + `stress_controls`.

## Methodological interpretation

Each structural base in `base_scenarios/` is crossed with an **active subset** of traffic profiles (TP01–TP12) per `benchmark_definition.csv`, yielding **540** environmental simulations plus **30** stress/control runs.

Mobility and map settings originate from the legacy mobility corpus (migrated maps/worldSize); traffic overlays replace `Events*` blocks and adjust `Group*.msgTtl`.

Traces are **synthetic/semi-synthetic**: real map geometry constrains movement, but mobility patterns and messages are simulator-generated.

## Current status

570 `.settings` files and 570 combined-manifest rows; 45 structural bases validated in `base_scenarios/`.

## Pending items

Freeze manifest after protocol comparison phase; merge `manifest_revision.csv` into main manifest.

## Internal links

[03-Base-Scenarios](03-Base-Scenarios), [04-Scenario-Families](04-Scenario-Families), [05-Traffic-Profiles](05-Traffic-Profiles)

## Paper usage

Methods — experimental setup.
