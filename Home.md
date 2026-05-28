# The ONE Scenario Corpus

A reproducible benchmark corpus of synthetic DTN/OppNet scenarios and traffic profiles for routing research.

## Project summary

This project provides a curated and reproducible corpus of synthetic scenarios for The ONE simulator, designed to evaluate routing protocols in Delay-Tolerant and Opportunistic Networks.

The corpus separates:
- base mobility scenarios;
- traffic profiles;
- stress scenarios;
- protocol overlays;
- analysis scripts;
- generated metrics, figures, and reports.

The goal is to support controlled comparison of DTN routing protocols and to provide a foundation for future dynamic routing protocol selection based on scenario features and simulation outcomes.

This is a synthetic benchmark corpus, not a collection of real-world traces.

## Current corpus status

| Component | Description | Status |
|---|---|---|
| Base scenarios | Mobility-only scenarios without traffic profiles | Available |
| Main corpus | Base scenarios combined with Traffic Profiles | Available |
| Stress set | Extreme scenarios for protocol stress testing | Available |
| Traffic Profiles | 12 controlled message-generation profiles | Available |
| Protocol overlays | Epidemic, Prophet, Spray-and-Wait, MaxProp, etc. | Available |
| Analysis pipeline | Features, correlation, clustering, figures, and reports | Available |

## Why this corpus exists

Evaluating DTN routing protocols is difficult because results depend strongly on mobility, contact opportunities, message generation, TTL, buffer pressure, and traffic directionality.

This project addresses that problem by providing:
- a controlled set of scenario families;
- explicit traffic profiles;
- reproducible simulation commands;
- measurable diversity validation;
- documented benchmark metrics.

## Benchmark structure

```text
Base scenario
    + Traffic Profile
    + Routing Protocol Overlay
    + Report Configuration
    = Simulation Run

Simulation Run
    -> MessageStatsReport
    -> Connectivity reports
    -> Spatial occupancy reports
    -> Analysis pipeline
    -> Figures, tables, and benchmark KPIs
```

Mobility, traffic, protocol, and outcome are separate layers by design.

## Wiki navigation

| Section | Description |
|---|---|
| [Installation](Installation) | How to configure The ONE and prepare the environment |
| [Maps](02-Maps-and-Map-Generation) | Maps used by each scenario family and how to generate them |
| [Usage](Usage) | How to run simulations, protocols, reports, and analysis scripts |
| [Scenario Families](05-Scenario-Families) | Overview of all families and their methodological role |
| [Urban family](06-Urban-Family) | HelsinkiDowntown map, U1–U7, paper-ready figures |
| [Campus family](07-Campus-Family) | KumpulaCampus map, C1–C6, paper-ready figures |
| [Vehicles family](08-Vehicles-Family) | ManhattanMidtownGrid map, V1–V5, paper-ready figures |
| [Rural family](09-Rural-Family) | NuuksioSparseTrails map, R1–R12, paper-ready figures |
| [Disaster family](10-Disaster-Family) | HelsinkiDisrupted map, D1–D9, paper-ready figures |
| [Social family](11-Social-Family) | KallioCommunityCompact map, S1–S6, paper-ready figures |
| [Traffic Profiles](Traffic-Profiles) | Definition and justification of TP01-TP12 |
| [Protocol Benchmarking](Protocol-Benchmarking) | How to compare routing protocols using the corpus |
| [Diversity Validation](Diversity-Validation) | Pearson, Spearman, cosine distance, clustering, silhouette, and ablation |
| [Figures and Tables](Figures-and-Tables) | Final figures and tables used for the paper |
| [Reproducibility](Reproducibility) | Exact commands, expected outputs, and regeneration workflow |
| [References](References) | Main references and bibliography |

## Repository structure

| Path | Purpose |
|---|---|
| `base_scenarios/` | Base mobility scenarios without Traffic Profiles |
| `corpus_v1/` | Main benchmark corpus with Traffic Profiles |
| `stress_controls/` | Stress scenarios for extreme protocol evaluation |
| `analysis/` | Scripts for feature extraction, validation, figures, and reports |
| `analysis/data/` | Generated CSV files |
| `analysis/reports/` | Generated methodological and validation reports |
| `analysis/figures/` | Generated figures |
| `analysis/protocol_overlays/` | Routing protocol configurations |

## What you can do

With this repository you can:
- run a single The ONE scenario;
- run a complete scenario family;
- run all scenarios using the same Traffic Profile;
- compare routing protocols under identical conditions;
- regenerate all benchmark metrics;
- reproduce the figures and tables used in the paper;
- inspect scenario diversity using correlation, distance, and clustering analyses.

## Scientific status

The current benchmark is considered ready for paper writing as a curated synthetic benchmark corpus.

The corpus is not intended to be a collection of real-world traces. Instead, it is a controlled synthetic benchmark designed to cover relevant DTN/OppNet conditions.

Known limitations are documented explicitly, including:
- synthetic mobility;
- map-dependent spatial coverage;
- finite simulation windows;
- traffic-profile sensitivity;
- routing-protocol-dependent performance.

## Main references

This project builds on:
- The ONE simulator for DTN protocol evaluation;
- Delay-Tolerant and Opportunistic Network evaluation literature;
- routing protocol evaluation studies;
- clustering, correlation, and silhouette analysis for corpus validation.

Detailed bibliography: [References](References).
