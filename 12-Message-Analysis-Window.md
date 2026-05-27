# Message analysis window

**Status:** draft | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Which messages to include when comparing routing outcomes.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| Policy | [message_analysis_window_policy.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/canonical/message_analysis_window_policy.md) |

**Recommended policy B: TTL-aware window + 5% warmup**

```
valid message m iff 0.05*endTime <= t_create(m) <= endTime - msgTtl
```

Late messages in last 10%: label **censored_late**, exclude from latency comparison.

## Methodological interpretation

Without a consistent analysis window, protocol comparisons are **biased** by late-created messages that cannot deliver before simulation end. Policy B accounts for TTL and warmup.

**Do not compare routing protocols until this window is implemented in the output_metrics pipeline.**

## Current status

Policy documented; **not yet enforced** in automated analysis.

## Pending items

- **Blocker:** Implement window filter in `output_metrics` / protocol comparison scripts.
- Validate censored_late counts per TP before paper results.

## Internal links

[10-Message-Creation-Time](10-Message-Creation-Time), [11-Simulation-Time-Policy](11-Simulation-Time-Policy), [13-Benchmark-Protocol-Comparison](13-Benchmark-Protocol-Comparison)

## Paper usage

Methods — metric window; required before Results.
