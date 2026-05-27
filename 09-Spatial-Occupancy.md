# Spatial occupancy

**Status:** stable | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Grid-based mobility coverage methodology.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| Metrics CSV | `data/spatial_occupancy_metrics.csv` (**570 rows**) |
| Heatmaps | `figures/spatial_heatmaps/` |
| Methodology | [spatial_occupancy_report.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/spatial/spatial_occupancy_report.md) |

**Reports:** `SpatialOccupancyReport` + `NodePositionReport` (overlays: `spatial_occupancy_reports_overrides.txt`)

**Key metrics:**
- `final_coverage_pct` — fraction of grid cells visited
- `time_to_50/80/90pct` — time to coverage milestones
- `coverage_accessible_ratio` — visited cells on road bbox vs full world
- `cells_visited_pct`, `map_dataset`

## Methodological interpretation

| Observation | Meaning |
|-------------|---------|
| Low world coverage (~8–10%) on WDM | Nodes use **roads**, not full rectangle world |
| High accessible ratio | Visited area is on streets, not empty space |
| **Low coverage ≠ low connectivity** | Mobility can be active but world grid is oversized |

Spatial occupancy measures **where nodes move**, not **who meets whom**. Do not use coverage alone as a connectivity proxy.

## Current status

**570/570** scenarios have spatial metrics and heatmaps.

## Pending items

Document MAP_UNDERUSED patterns in revision plan; crop worldSize where recommended.

## Internal links

[06-Feature-Space](06-Feature-Space), [11-Simulation-Time-Policy](11-Simulation-Time-Policy)

## Paper usage

Methods — spatial representativeness; Discussion.
