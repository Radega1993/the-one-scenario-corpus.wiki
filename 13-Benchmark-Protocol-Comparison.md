# Benchmark protocol comparison

**Status:** draft | **Updated:** 2026-05-27 18:12 UTC

## Purpose

How to compare routing protocols fairly on corpus_v1.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| Benchmark splits | `corpus_v1/manifest_revision.csv` |
| Protocol overlays | `analysis/protocol_overlays/` |

**Prerequisites:** message analysis window closed ([12-Message-Analysis-Window](12-Message-Analysis-Window)).

## Methodological interpretation

1. **Subset:** `benchmark_split=main` (TP01–TP08, viable bases).
2. **Fixed settings:** same mobility, map, TP; only `Group.router` changes.
3. **Metrics:** primary four from [08-Output-Metrics](08-Output-Metrics).
4. **Window:** TTL-aware message filter (policy B).
5. **Runs:** N seeds or confidence intervals if time permits.

**Stress tier** (TP10, TP04, 07_stress_controls): report separately. **Control tier** (TP12): validate partition behavior, not delivery ranking.

## Current status

Plan documented; **no protocol comparison runs yet**.

## Pending items

Select protocol set; run on main split after analysis window implemented.

## Internal links

[08-Output-Metrics](08-Output-Metrics), [12-Message-Analysis-Window](12-Message-Analysis-Window), [15-Paper-Freeze-Checklist](15-Paper-Freeze-Checklist)

## Paper usage

Methods — protocol comparison; Results.
