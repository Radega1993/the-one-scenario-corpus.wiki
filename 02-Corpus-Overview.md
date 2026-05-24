# Corpus overview

**Status:** stable | **Updated:** 2026-05-24 10:28 UTC

## Purpose

Describe corpus versions, scale, and versioning policy.

## Relevant data and paths

| Version | Scenarios | Path | Role |
|---------|----------:|------|------|
| corpus_v1 | 60 | `scenarios/corpus_v1/` | Historical mobility base |
| corpus_v2 | **720** | `scenarios/corpus_v2/` | **Active** benchmark |
| corpus_dropped_v1 | 10 | `scenarios/corpus_dropped_v1/` | Archived v1 scenarios |

**Manifest:** `scenarios/corpus_v2/manifest.csv`  
**Revision sidecar:** `manifest_revision.csv` (`benchmark_split`: main / stress / control)  
**Generator:** `generate_corpus_v2_traffic.py`  
**Changelog:** [corpus_v2_revision_changelog.md](../analysis/reports/project/corpus_v2_revision_changelog.md)

There is **no corpus_v3** — revisions are applied in-place to corpus_v2.

## Methodological interpretation

Corpus_v2 expands each v1 mobility base with **12 traffic profiles (TP01–TP12)** as orthogonal experimental factors. Mobility and map settings come from v1; traffic overlays replace `Events*` blocks and adjust `Group*.msgTtl`.

Traces are **synthetic/semi-synthetic**: real map geometry constrains movement, but mobility patterns and messages are simulator-generated.

## Current status

720 `.settings` files and 720 manifest rows; consistent by family and TP.

## Pending items

Freeze manifest after protocol comparison phase; merge `manifest_revision.csv` into main manifest.

## Internal links

[03-Scenario-Families](03-Scenario-Families), [04-Traffic-Profiles](04-Traffic-Profiles)

## Paper usage

Methods — experimental setup.
