# Message creation time

**Status:** draft | **Updated:** 2026-05-24 10:28 UTC

## Purpose

When messages are created during simulation.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| Audit | [message_creation_time_audit.md](../analysis/reports/validation/message_creation_time_audit.md) |
| Summary CSV | `data/message_creation_time_summary.csv` |

**Default:** `Scenario.endTime = 43200` s (12 h).

## Methodological interpretation

**Messages are NOT all injected at t=0.** First creation ≥ `interval_min` after sim start.

| TP | Temporal behavior |
|----|-------------------|
| TP01–TP06, TP08–TP12 | Spread across simulation (~median 50% endTime) |
| TP07 | Burst window ~20–28% endTime |
| TP02 | Often latest creations near end (long intervals) |

~10% of messages may appear in the last 10% of simulation for many TPs — affects latency interpretation.

## Current status

Audit complete for corpus_v2; temporal patterns documented per TP.

## Pending items

Link creation-time filters to output_metrics pipeline.

## Internal links

[04-Traffic-Profiles](04-Traffic-Profiles), [10-Simulation-Time-Policy](10-Simulation-Time-Policy), [11-Message-Analysis-Window](11-Message-Analysis-Window)

## Paper usage

Methods — traffic temporal design.
