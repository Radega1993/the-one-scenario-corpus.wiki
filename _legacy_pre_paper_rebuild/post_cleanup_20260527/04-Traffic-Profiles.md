# Traffic profiles (TP01–TP12)

**Status:** stable | **Updated:** 2026-05-24 10:28 UTC

## Purpose

Document traffic overlays as **experimental factors**.

## Relevant data and paths

| TP | Name | Intent |
|----|------|--------|
| TP01 | Baseline | Reference load |
| TP02 | LowLoad | Sparse messages |
| TP03 | ManySmall | High rate, small size |
| TP04 | FewLarge | Large messages (stress) |
| TP05 | CriticalTTL | Short TTL |
| TP06 | OneToMany | Fan-out |
| TP07 | BurstWindow | Mid-sim burst (**burst window** profile) |
| TP08 | HubTarget | Hub traffic |
| TP09 | Bimodal | Two generators |
| TP10 | Storm | Congestion (**stress** profile) |
| TP11 | ManyToOne | Many-to-one |
| TP12 | GroupToGroup | Cross-group (partition control) |

**Docs:** [corpus_v1/README.md](../corpus_v1/README.md)  
**Validation:** [tp_validation_report.md](../analysis/reports/validation/tp_validation_report.md)  
**KPI analysis:** [traffic_profile_kpi_analysis.md](../analysis/reports/canonical/traffic_profile_kpi_analysis.md)  
**CSV:** `analysis/data/traffic_profile_kpi_summary.csv`

## Methodological interpretation

Traffic profiles are **designed experimental factors**, not empirical traffic traces. Each TP modifies message generation (`Events*`) and TTL (`Group*.msgTtl`) while holding mobility constant.

TP12 serves as a **partition control** (cross-group messaging); TP04/TP10 are **stress** tiers. Protocol comparisons should hold TP fixed when comparing routers.

## Current status

All 12 TPs applied to all 60 bases; validation report available.

## Pending items

TP04 message sizes (500k–2M) sufficient after revision? TP05 msgTtl mismatches on U4/U6 documented as intentional.

## Internal links

[09-Message-Creation-Time](09-Message-Creation-Time), [11-Message-Analysis-Window](11-Message-Analysis-Window)

## Paper usage

Methods — traffic workload; experimental design.
